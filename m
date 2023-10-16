From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm-oracle: init at 21
Date: Mon, 16 Oct 2023 17:36:23 +0000
Message-ID: <259639.rc1361035239@nixpkgs.nixlore.dev>
In-Reply-To: <259639.rc1360456939@nixpkgs.nixlore.dev>
References: <259639@nixpkgs.nixlore.dev> <259639.rc1360456939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259639#discussion_r1361035239
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16481,9 +16481,12 @@ with pkgs;
>    openjdk = jdk;
>    openjdk_headless = jdk_headless;
>  
> +  graalvmPackages =
> +    recurseIntoAttrs (callPackage ../development/compilers/graalvm { });
>    graalvmCEPackages =
>      recurseIntoAttrs (callPackage ../development/compilers/graalvm/community-edition { });
>    graalvm-ce = graalvmCEPackages.graalvm-ce;

I thought that the others may not make sense for now as they are not available for oracle?
