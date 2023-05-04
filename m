From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperless-ngx: 1.14.2 -> 1.14.4
Date: Thu, 04 May 2023 22:17:23 +0000
Message-ID: <229923.rc1185565923@nixpkgs.nixlore.dev>
In-Reply-To: <229923.rc1185409918@nixpkgs.nixlore.dev>
References: <229923@nixpkgs.nixlore.dev> <229923.rc1185409918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229923#discussion_r1185565923
X-GitHub-Login: e1mo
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

Thanks for the suggestion @IndeedNotJames, but besides the fact that I don't have access to a Mac of any sort (especially none that has nix on it) and that this is a different topic I think that's out of scope for an update PR, especially since darwin builds were (to my knoweledge) already broken prior to this update.
That's why I think a separate PR would be the right place for this.
