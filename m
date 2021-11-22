From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add pythonPackages.csv-diff and dependencies
Date: Mon, 22 Nov 2021 13:15:22 +0000
Message-ID: <146990.rc754266388@nixpkgs.nixlore.dev>
In-Reply-To: <146990.patch.dcd6a48987af@nixpkgs.nixlore.dev>
References: <146990@nixpkgs.nixlore.dev> <146990.patch.dcd6a48987af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146990#discussion_r754266388
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-pydocstyle/default.nix b/pkgs/development/python-modules/pytest-pydocstyle/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0cs30fjlknrqww2cb5ih9w8mypx28zjjc0aabx4vgysjfbjfxrxl";
> +  };
> +
> +  propagatedBuildInputs = [
> +    pydocstyle
> +    pytest

pytest plugins always have pytest in buildInputs so that overriding is easier.
