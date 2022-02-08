From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packagekit: update to flakes branch
Date: Tue, 08 Feb 2022 14:31:17 +0000
Message-ID: <94055.rc801693016@nixpkgs.nixlore.dev>
In-Reply-To: <94055.patch.92a6ad8626eb@nixpkgs.nixlore.dev>
References: <94055@nixpkgs.nixlore.dev> <94055.patch.92a6ad8626eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94055#discussion_r801693016
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/packagekit/default.nix b/pkgs/tools/package-management/packagekit/default.nix
> @@ -1,52 +1,82 @@
> [...]
>    pname = "packagekit";
> -  version = "1.1.13";
> +  version = "1.2.5pre";
>  
>    outputs = [ "out" "dev" ];
>  
>    src = fetchFromGitHub {
>      owner = "hughsie";

The repo is now `PackageKit/PackageKit`.
