From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperless-ngx: 1.14.2 -> 1.14.4
Date: Fri, 05 May 2023 12:35:40 +0000
Message-ID: <229923.rc1186040499@nixpkgs.nixlore.dev>
In-Reply-To: <229923.rc1185409918@nixpkgs.nixlore.dev>
References: <229923@nixpkgs.nixlore.dev> <229923.rc1185409918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229923#discussion_r1186040499
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
> @@ -82,7 +82,7 @@ let
>      pname = "paperless-ngx-frontend";
>      inherit version src;
>  
> -    npmDepsHash = "sha256-wUlybMxnXLNmeu2z+RFFOHVEhH12XD3ZfMo5K+HSBpY=";
> +    npmDepsHash = "sha256-XTk4DpQAU/rI2XoUvLm0KVjuXFWdz2wb2EAg8EBVEdU=";
>  
>      nativeBuildInputs = [

I wasn't aware there is an ongoing build issue on `darwin`.
But if this is an ongoing issue, why isn't this package marked as broken on `darwin` via `meta.broken = stdenv.isDarwin`? :eyes:
