From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodejs-12_x: remove
Date: Mon, 04 Jul 2022 17:00:32 +0000
Message-ID: <180066.rc913152940@nixpkgs.nixlore.dev>
In-Reply-To: <180066.patch.2674894432ab@nixpkgs.nixlore.dev>
References: <180066@nixpkgs.nixlore.dev> <180066.patch.2674894432ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180066#discussion_r913152940
X-GitHub-Login: thiagokokada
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

Shouldn't we add a throw alias for `nodejs-slim-12_x` too 🤔 ?
