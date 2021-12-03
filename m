From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python39Packages.pyautogui: init at 0.9.53
Date: Fri, 03 Dec 2021 20:18:36 +0000
Message-ID: <142698.rc762218458@nixpkgs.nixlore.dev>
In-Reply-To: <142698.patch.0af9db3847e5@nixpkgs.nixlore.dev>
References: <142698@nixpkgs.nixlore.dev> <142698.patch.0af9db3847e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142698#discussion_r762218458
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytweening/default.nix b/pkgs/development/python-modules/pytweening/default.nix
> @@ -0,0 +1,13 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "pytweening";
> +  version = "1.0.4";
> +  doCheck = false;
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-hTMoLPcLMd6KBJnhz0IJMLABPHhxGIcrLsiZOCeS4uY=";
> +  };

Please add `meta` to this package.
