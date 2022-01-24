From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 14.6.3 -> 14.7.0
Date: Mon, 24 Jan 2022 19:57:33 +0000
Message-ID: <156299.c1020488101@nixpkgs.nixlore.dev>
In-Reply-To: <156299@nixpkgs.nixlore.dev>
References: <156299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156299#issuecomment-1020488101
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting f007b794c758000a275b00dd0695d2fb155195f0 did the trick. But apparently the [backup creation NixOS test](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/gitlab.nix#L141) failed.
