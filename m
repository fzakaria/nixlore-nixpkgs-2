From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heroic: Add GStreamer dependencies to FHS environment
Date: Sat, 18 Mar 2023 02:43:54 +0000
Message-ID: <215248.rc1140904929@nixpkgs.nixlore.dev>
In-Reply-To: <215248.rc1140866667@nixpkgs.nixlore.dev>
References: <215248@nixpkgs.nixlore.dev> <215248.rc1140866667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215248#discussion_r1140904929
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/heroic/fhsenv.nix b/pkgs/games/heroic/fhsenv.nix
> @@ -81,22 +82,31 @@ buildFHSUserEnv {
> [...]
>      libxml2
>      mpg123
>      ncurses
>      ocl-icd
> +    openal
>      openldap
> +    openssl
> +    openssl_1_1

Surprisingly, Wine-GE was trying to load both versions of `libssl`.
