From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] libvirt: add patch for CVE-2020-25637
Date: Thu, 04 Feb 2021 07:09:56 +0000
Message-ID: <111708.rc569991288@nixpkgs.nixlore.dev>
In-Reply-To: <111708.patch.dea45a4de2d7@nixpkgs.nixlore.dev>
References: <111708@nixpkgs.nixlore.dev> <111708.patch.dea45a4de2d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111708#discussion_r569991288
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
> @@ -33,6 +33,27 @@ in stdenv.mkDerivation rec {
> [...]
> +      sha256 = "1gz21hjaf02yqrx7ziyqsxcrrrf2fcw1h8py1rqkqbfcg146yn3y";
> +    })
> +    (fetchpatch {
> +      name = "libvirt-CVE-2020-25637-p3";
> +      url = "https://libvirt.org/git/?p=libvirt.git;a=patch;h=e4116eaa44cb366b59f7fe98f4b88d04c04970ad";
> +      sha256 = "1m0408hnsyb8b7r88g2ykbfd0dc4971yndy07x7wkpzgayk1igjr";
> +    })
> +    # Part of the CVE-2020-25637 patches, but checked in to fix a merge conflict

To make it easier to find the original patch, could you add the URL of the patch to the comment as well?
