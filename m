From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sphinx_rtd_theme: 0.4.3 -> 0.5.1
Date: Thu, 01 Apr 2021 07:45:28 +0000
Message-ID: <118180.rc605443982@nixpkgs.nixlore.dev>
In-Reply-To: <118180.patch.784242967724@nixpkgs.nixlore.dev>
References: <118180@nixpkgs.nixlore.dev> <118180.patch.784242967724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118180#discussion_r605443982
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx_rtd_theme/default.nix b/pkgs/development/python-modules/sphinx_rtd_theme/default.nix
> @@ -8,25 +8,26 @@
> [...]
>      inherit pname version;
> -    sha256 = "728607e34d60456d736cc7991fd236afb828b21b82f956c5ea75f94c8414040a";
> +    sha256 = "19c31qhfiqbm6y7mamglrc2mc7l6n4lasb8jry01lc67l3nqk9pd";
>    };
>  
>    propagatedBuildInputs = [ sphinx ];
>  
>    checkInputs = [ readthedocs-sphinx-ext pytest ];

Can you switch to pytestCheckHook?
