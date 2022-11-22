From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression of revisionWithDefault from lib/trivial.nix
Date: Tue, 22 Nov 2022 12:09:12 +0000
Message-ID: <202244.c1323566387@nixpkgs.nixlore.dev>
In-Reply-To: <202244@nixpkgs.nixlore.dev>
References: <202244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202244#issuecomment-1323566387
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i can't reproduce on nix 2.11

maybe it's because instead of using a submodule i symlinked nixpkgs to nix/nixos-unstable because my internet is slow

could you try copying/symlinking the nixpkgs repo to nix/nixos-unstable and see if that gives the same error

could you show what the error is on nix 2.3< because error reporting has improved since then
