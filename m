From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperless-ngx: 1.14.2 -> 1.14.4
Date: Thu, 04 May 2023 22:05:34 +0000
Message-ID: <229923.rc1185559157@nixpkgs.nixlore.dev>
In-Reply-To: <229923.rc1185409918@nixpkgs.nixlore.dev>
References: <229923@nixpkgs.nixlore.dev> <229923.rc1185409918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229923#discussion_r1185559157
X-GitHub-Login: wegank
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

I tried this on my machine a few months ago and it did not work. Probably needs more insight.
