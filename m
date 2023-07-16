From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.speechbrain: init at 0.5.14
Date: Sun, 16 Jul 2023 09:29:00 +0000
Message-ID: <243290.rc1264648239@nixpkgs.nixlore.dev>
In-Reply-To: <243290.rc1264586609@nixpkgs.nixlore.dev>
References: <243290@nixpkgs.nixlore.dev> <243290.rc1264586609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243290#discussion_r1264648239
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hyperpyyaml/default.nix b/pkgs/development/python-modules/hyperpyyaml/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "hyperpyyaml";
> +  version = "1.2.1";
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub {
> +    owner = "speechbrain";
> +    repo = "hyperpyyaml";

From my experience, @SuperSandro2000 recommends not using `pname` here but hardcoding the repo name instead.
