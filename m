From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodehun: init at 3.0.2
Date: Thu, 13 Jul 2023 09:59:01 +0000
Message-ID: <243027.rc1262327176@nixpkgs.nixlore.dev>
In-Reply-To: <243027.rc1262198428@nixpkgs.nixlore.dev>
References: <243027@nixpkgs.nixlore.dev> <243027.rc1262198428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243027#discussion_r1262327176
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nodehun/default.nix b/pkgs/development/tools/nodehun/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, fetchFromGitHub
> +, lib
> +, nodePackages
> +, nodejs
> +, python3
> +}:
> +
> +buildNpmPackage rec {

The `rec` wasn't needed so I just removed it. Thanks for the review!
