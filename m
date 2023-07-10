From: "thornycrackers" <thornycrackers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pytest-pudb: init at 0.7.0
Date: Mon, 10 Jul 2023 15:50:55 +0000
Message-ID: <242136.rc1258465645@nixpkgs.nixlore.dev>
In-Reply-To: <242136.rc1256577080@nixpkgs.nixlore.dev>
References: <242136@nixpkgs.nixlore.dev> <242136.rc1256577080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242136#discussion_r1258465645
X-GitHub-Login: thornycrackers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-pudb/default.nix b/pkgs/development/python-modules/pytest-pudb/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "pytest-pudb";
> +  version = "0.7.0";
> +  format = "setuptools";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-DqhzFtOcghY9NAwooWjgihY7jT9ITmClPJ/V7v5DLGM=";

updated
