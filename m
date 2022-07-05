From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodejs-12_x: remove
Date: Tue, 05 Jul 2022 20:58:55 +0000
Message-ID: <180066.rc914199314@nixpkgs.nixlore.dev>
In-Reply-To: <180066.rc913152940@nixpkgs.nixlore.dev>
References: <180066@nixpkgs.nixlore.dev> <180066.rc913152940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180066#discussion_r914199314
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8081,10 +8077,6 @@ with pkgs;
>  
>    nodejs-slim = nodejs-slim-16_x;
>  
> -  nodejs-12_x = callPackage ../development/web/nodejs/v12.nix { };
> -  nodejs-slim-12_x = callPackage ../development/web/nodejs/v12.nix {

we could, although we didn't do that for `nodejs-10_x`, either
