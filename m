From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Move systemd-lib.nix and systemd-unit-options.nix into utils
Date: Sun, 21 Nov 2021 04:23:40 +0000
Message-ID: <146815.c974753368@nixpkgs.nixlore.dev>
In-Reply-To: <146815@nixpkgs.nixlore.dev>
References: <146815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146815#issuecomment-974753368
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin Yea, there was a discussion about that (regarding this very code) on matrix earlier today. While I generally agree with the sentiment, it's worth noting that e.g. [the networkd module](https://github.com/NixOS/nixpkgs/blob/851495a752f9f631cf47637df1d6e7a301920ba4/nixos/modules/system/boot/networkd.nix) would have a really gross `let inherit`. I suppose I could just prefix all the function calls with `foo.`, but that makes for a frustratingly massive git diff.
