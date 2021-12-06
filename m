From: "shikanime" <shikanime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.dbt-core: init at 1.0.0
Date: Mon, 06 Dec 2021 21:43:14 +0000
Message-ID: <146767.rc763421574@nixpkgs.nixlore.dev>
In-Reply-To: <146767.rc762620265@nixpkgs.nixlore.dev>
References: <146767@nixpkgs.nixlore.dev> <146767.rc762620265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146767#discussion_r763421574
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbt-bigquery/default.nix b/pkgs/development/python-modules/dbt-bigquery/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "dbt-bigquery";
> +  version = "0.21.0";
> +
> +  disabled = pythonOlder "3.7";
> +
> +  propagatedBuildInputs = [
> +    autopep8

TBH, I'm not sure, it seems that only the test phase uses it, but I can't find anything about autopep8 or pycodestyle in DBT and all dependencies.
