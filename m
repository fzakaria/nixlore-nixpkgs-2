From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.tensorflow-datasets: 4.8.2 -> 4.9.2
Date: Wed, 12 Jul 2023 21:03:54 +0000
Message-ID: <243010.rc1261723379@nixpkgs.nixlore.dev>
In-Reply-To: <243010.rc1261662738@nixpkgs.nixlore.dev>
References: <243010@nixpkgs.nixlore.dev> <243010.rc1261662738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243010#discussion_r1261723379
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mwtypes/default.nix b/pkgs/development/python-modules/mwtypes/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +, jsonable
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "mwtypes";
> +  version = "0.3.2";
> +
> +  src = fetchPypi {

Because unfortunately there are no releases/tags on the repo.
