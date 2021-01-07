From: "glittershark" <glittershark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-ce-20.2.0 -> 20.3.0 + darwin support.
Date: Thu, 07 Jan 2021 14:36:24 +0000
Message-ID: <105815.rc553365951@nixpkgs.nixlore.dev>
In-Reply-To: <105815.rc550913632@nixpkgs.nixlore.dev>
References: <105815@nixpkgs.nixlore.dev> <105815.rc550913632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105815#discussion_r553365951
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition.nix b/pkgs/development/compilers/graalvm/community-edition.nix
> @@ -60,40 +72,57 @@ let
> [...]
> +           #
> +           #   graalvm-ce-java11-20.3.0/*
> +           #
> +           # while on Darwin it looks like this:
> +           #
> +           #   graalvm-ce-java11-20.3.0/Contents/Home/*
> +           #
> +           # We therefor use --strip-components=1 vs 3 depending on the platform.

looks really good, thanks!
