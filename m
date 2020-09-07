From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Mon, 07 Sep 2020 07:32:01 +0000
Message-ID: <97146.c688103974@nixpkgs.nixlore.dev>
In-Reply-To: <97146@nixpkgs.nixlore.dev>
References: <97146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97146#issuecomment-688103974
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Haskell boostrap on aarch64](https://hydra.nixos.org/build/126391821) is broken.  I can't see any relevant change (since master where it works), and I can reproduce the segfault on [the shared box](https://github.com/nix-community/aarch64-build-box).  EDIT: I opened https://github.com/NixOS/nixpkgs/issues/97407

Still, I don't think we should block merge to master because of this, in our situation.
