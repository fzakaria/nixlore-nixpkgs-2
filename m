From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.tensorflow-datasets: 4.8.2 -> 4.9.2
Date: Tue, 18 Jul 2023 05:58:59 +0000
Message-ID: <243010.rc1266264201@nixpkgs.nixlore.dev>
In-Reply-To: <243010.rc1261662222@nixpkgs.nixlore.dev>
References: <243010@nixpkgs.nixlore.dev> <243010.rc1261662222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243010#discussion_r1266264201
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mwcli/default.nix b/pkgs/development/python-modules/mwcli/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +, pythonRelaxDepsHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "mwcli";
> +  version = "0.0.3";
> +
> +  src = fetchPypi {

Because unfortunately there are no releases/tags on the repo.
