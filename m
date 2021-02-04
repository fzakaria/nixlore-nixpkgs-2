From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] libvirt: add patch for CVE-2020-25637
Date: Thu, 04 Feb 2021 09:05:03 +0000
Message-ID: <111708.rc570054064@nixpkgs.nixlore.dev>
In-Reply-To: <111708.rc570045544@nixpkgs.nixlore.dev>
References: <111708@nixpkgs.nixlore.dev> <111708.rc570045544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111708#discussion_r570054064
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
> @@ -33,6 +33,28 @@ in stdenv.mkDerivation rec {
> [...]
> +    })
> +    (fetchpatch {
> +      name = "libvirt-CVE-2020-25637-p3";
> +      url = "https://libvirt.org/git/?p=libvirt.git;a=patch;h=e4116eaa44cb366b59f7fe98f4b88d04c04970ad";
> +      sha256 = "1m0408hnsyb8b7r88g2ykbfd0dc4971yndy07x7wkpzgayk1igjr";
> +    })
> +    # Part of the CVE-2020-25637 patches, but checked in to fix a merge conflict
> +    # Modified from https://libvirt.org/git/?p=libvirt.git;a=patch;h=a63b48c5ecef077bf0f909a85f453a605600cf04

In vim, ctrl-x decrements a number under the cursor, and I've got another hotkey that sometimes makes me accidentally hit ctrl-x :man_facepalming:;
Thanks for catching that
