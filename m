From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] breath-theme: init at unstable-2022-12-22
Date: Wed, 27 Jul 2022 21:34:28 +0000
Message-ID: <183129.rc931600967@nixpkgs.nixlore.dev>
In-Reply-To: <183129@nixpkgs.nixlore.dev>
References: <183129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183129#discussion_r931600967
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/breath/default.nix b/pkgs/data/themes/breath/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +, kdecoration
> +, plasma-workspace
> +, qtbase
> +}:
> +
> +mkDerivation rec {
> +  pname = "breath-theme";
> +  version = "3130eb1addeebb4b93f1192c377383618ebecaa3";

Please follow the [guidelines](https://nixos.org/manual/nixpkgs/stable/#sec-package-naming) on versioning. It should be `unstable-YYYY-MM-DD`.
