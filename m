From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.speechbrain: init at 0.5.14
Date: Thu, 13 Jul 2023 21:14:28 +0000
Message-ID: <243290.rc1263060442@nixpkgs.nixlore.dev>
In-Reply-To: <243290.rc1263046816@nixpkgs.nixlore.dev>
References: <243290@nixpkgs.nixlore.dev> <243290.rc1263046816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243290#discussion_r1263060442
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hyperpyyaml/default.nix b/pkgs/development/python-modules/hyperpyyaml/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, pyyaml
> +, ruamel-yaml
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "hyperpyyaml";
> +  version = "1.2.1";
> +

Done. I thought that the convention was to not put it as it is the default.
