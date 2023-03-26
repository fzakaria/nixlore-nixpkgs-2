From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sun, 26 Mar 2023 21:30:42 +0000
Message-ID: <209870.rc1148650288@nixpkgs.nixlore.dev>
In-Reply-To: <209870.patch.5f57c2e0f97a@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.patch.5f57c2e0f97a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1148650288
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39586,4 +39586,6 @@ with pkgs;
>    udict = callPackage ../applications/misc/udict { };
>  
>    duden = callPackage ../applications/misc/duden { };
> +
> +  tests-stdenv-gcc-stageCompare = callPackage ../test/stdenv/gcc-stageCompare.nix { };

please do not append entries to the end, they should be sorted to avoid merge conflicts.
