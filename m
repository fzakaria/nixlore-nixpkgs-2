From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [22.11] prismlauncher: use jdk17 instead of jdk, prismlauncher: 6.1 -> 6.3, prismlauncher: use qtWrapperArgs, prismlauncher: use ninja
Date: Mon, 03 Apr 2023 09:51:24 +0000
Message-ID: <224412.rc1155737264@nixpkgs.nixlore.dev>
In-Reply-To: <224412.patch.640f1d008141@nixpkgs.nixlore.dev>
References: <224412@nixpkgs.nixlore.dev> <224412.patch.640f1d008141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224412#discussion_r1155737264
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/default.nix b/pkgs/games/prismlauncher/default.nix
> @@ -34,16 +35,16 @@ in
>  
>  stdenv.mkDerivation rec {
>    pname = "prismlauncher";
> -  version = "5.2";
> +  version = "6.3";

The commit here is called `prismlauncher: 6.1 -> 6.3` which might be confusing, as it changed from 5.2 to 6.3. Maybe also backport the previous bump commits to make sure the history makes sense?

Alternatively, change the commit message here.
