From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages: init shap at 0.36.0
Date: Wed, 04 Nov 2020 15:38:43 +0000
Message-ID: <102729.rc517434810@nixpkgs.nixlore.dev>
In-Reply-To: <102729.patch.3f50332bc491@nixpkgs.nixlore.dev>
References: <102729@nixpkgs.nixlore.dev> <102729.patch.3f50332bc491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102729#discussion_r517434810
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slicer/default.nix b/pkgs/development/python-modules/slicer/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  disabled = isPy27;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "21d53aac4e78c93fd83c0fd2f8f9d8a2195ac079dffdc0da81cd749da0f2f355";
> +  };
> +
> +  checkInputs = [ pytestCheckHook pandas pytorch ];

tests?
