From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.postcss-cli: add passthru.tests
Date: Wed, 14 Jul 2021 17:02:37 +0000
Message-ID: <130204.rc669796528@nixpkgs.nixlore.dev>
In-Reply-To: <130204.rc669793783@nixpkgs.nixlore.dev>
References: <130204@nixpkgs.nixlore.dev> <130204.rc669793783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130204#discussion_r669796528
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/package-tests/postcss-cli.nix b/pkgs/development/node-packages/package-tests/postcss-cli.nix
> @@ -0,0 +1,21 @@
> +{ runCommand, postcss-cli }:
> +
> +let
> +  inherit (postcss-cli) packageName version;
> +in
> +
> +runCommand "${packageName}-tests" { meta.timeout = 3; }

I see this was suggested by the docs. I'll update those.
