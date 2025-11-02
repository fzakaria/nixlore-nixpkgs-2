From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus: does not build reproducibly
Date: Sun, 02 Nov 2025 19:11:20 +0000
Message-ID: <230290.c3478199658@nixpkgs.nixlore.dev>
In-Reply-To: <230290@nixpkgs.nixlore.dev>
References: <230290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230290#issuecomment-3478199658
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly there doesn't seem to be a difference between building with `-j8` and `-j16`, but those _are_ different from `-j1` and `-j3` (passing this value via `nix-build --option cores n`)
