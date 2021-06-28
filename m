From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnupg23: add variant for beta 2.3.3
Date: Mon, 28 Jun 2021 22:25:08 +0000
Message-ID: <121083.c870086886@nixpkgs.nixlore.dev>
In-Reply-To: <121083@nixpkgs.nixlore.dev>
References: <121083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121083#issuecomment-870086886
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a review comment, there was a patch that I'd just lazily commented out instead of trying to fix it and make it apply cleanly.

I'd recommend someone fixing it up - otherwise I worry someone will just `rm default.nix; mv gpg-231.nix default.nix; sed -i s/2.3.1/2.4/g` whenever 2.4 is out.

Additionally, this entire derivation could just likely just override parts of the stable gpg derivation, more akin to https://github.com/nix-community/nixpkgs-wayland/blob/28693be2736ea60c88cc48c32410f99587b77b45/pkgs/imv/default.nix

EDIT: I'm also bitter that TPM has pretty freaking poor support for keys/curves/etc...
