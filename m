From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update cli11 and micromamba
Date: Fri, 24 Jun 2022 14:15:46 +0000
Message-ID: <178807.rc906109568@nixpkgs.nixlore.dev>
In-Reply-To: <178807.patch.fcc334d7d65c@nixpkgs.nixlore.dev>
References: <178807@nixpkgs.nixlore.dev> <178807.patch.fcc334d7d65c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178807#discussion_r906109568
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/micromamba/default.nix b/pkgs/tools/package-management/micromamba/default.nix
> @@ -66,6 +66,7 @@ stdenv.mkDerivation rec {
>      description = "Reimplementation of the conda package manager";
>      homepage = "https://github.com/mamba-org/mamba";
>      license = licenses.bsd3;
> +    platforms = platforms.all;

This bit has just been merged to master https://github.com/NixOS/nixpkgs/pull/178801/commits/fcda800ae2a95fb10c432ce715030d6a6e8fd402
so let's remove it from this PR.
