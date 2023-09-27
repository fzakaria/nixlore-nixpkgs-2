From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goat: init at unstable-2022-08-15
Date: Wed, 27 Sep 2023 16:14:25 +0000
Message-ID: <257103.rc1338859890@nixpkgs.nixlore.dev>
In-Reply-To: <257103.rc1338832942@nixpkgs.nixlore.dev>
References: <257103@nixpkgs.nixlore.dev> <257103.rc1338832942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257103#discussion_r1338859890
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goat/package.nix b/pkgs/by-name/go/goat/package.nix
> @@ -0,0 +1,29 @@
> +{ lib
> +, fetchFromGitHub
> +, buildGoModule
> +,

Arrg, that bites me every time. :laughing: Wished the formatter would catch that...
