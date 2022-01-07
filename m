From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkYarnPackage: Change default arguments
Date: Fri, 07 Jan 2022 12:09:22 +0000
Message-ID: <153782.rc780225077@nixpkgs.nixlore.dev>
In-Reply-To: <153782.patch.aff72617ab1b@nixpkgs.nixlore.dev>
References: <153782@nixpkgs.nixlore.dev> <153782.patch.aff72617ab1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153782#discussion_r780225077
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
> @@ -160,8 +160,8 @@ in rec {
>  
>    mkYarnWorkspace = {
>      src,
> -    packageJSON ? src + "/package.json",
> -    yarnLock ? src + "/yarn.lock",
> +    packageJSON,
> +    yarnLock,

This breaks usages outside of Nixpkgs.
