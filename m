From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `extra-utils` is not allowed to refer to the following paths `util-linux-2.39-mount`
Date: Mon, 17 Jul 2023 20:25:01 +0000
Message-ID: <243820.c1638819147@nixpkgs.nixlore.dev>
In-Reply-To: <243820@nixpkgs.nixlore.dev>
References: <243820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243820#issuecomment-1638819147
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect it's related to https://github.com/NixOS/nixpkgs/blob/9f6bb855c25bc32ad09a92ba30acd8230f98d27e/nixos/modules/system/boot/stage-1.nix#L113-L127 and that that's not covered by any of the existing nixos tests.
