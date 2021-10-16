From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tabnine: support aarch64-darwin
Date: Sat, 16 Oct 2021 17:09:42 +0000
Message-ID: <141884.rc730288508@nixpkgs.nixlore.dev>
In-Reply-To: <141884.patch.86c83e8cf625@nixpkgs.nixlore.dev>
References: <141884@nixpkgs.nixlore.dev> <141884.patch.86c83e8cf625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141884#discussion_r730288508
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/tabnine/default.nix b/pkgs/development/tools/tabnine/default.nix
> @@ -7,6 +7,9 @@ let
>      } else if stdenv.hostPlatform.system == "x86_64-darwin" then {
>        name = "x86_64-apple-darwin";
>        sha256 = "sha256-87Hy1akNrZWQbKutkv4CToTyMcxRc7Y24o1+vI4pev8=";
> +    } else if stdenv.hostPlatform.system == "aarch64-darwin" then {

Why is this an elif chain instead of selecting an attribute from a list?
