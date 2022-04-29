From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pykickstart: init at 3.34
Date: Fri, 29 Apr 2022 10:35:06 +0000
Message-ID: <170064.rc861685707@nixpkgs.nixlore.dev>
In-Reply-To: <170064.patch.c5f462139535@nixpkgs.nixlore.dev>
References: <170064@nixpkgs.nixlore.dev> <170064.patch.c5f462139535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170064#discussion_r861685707
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pykickstart/default.nix b/pkgs/development/python-modules/pykickstart/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    owner = "pykickstart";
> +    repo = "pykickstart";
> +    rev = "r${version}";
> +    sha256 = "sha256-pWaPRX7UvavmryjGHQJM483gH2mAVyLmyl/9eKbClAo=";
> +  };
> +
> +  propagatedBuildInputs = [ requests ];
> +

please add pytestcheckhook and pythonimportchecks if possible
