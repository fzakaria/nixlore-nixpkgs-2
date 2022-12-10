From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-hcaptcha: init at 0.2.0
Date: Sat, 10 Dec 2022 02:10:21 +0000
Message-ID: <171405.rc1044947475@nixpkgs.nixlore.dev>
In-Reply-To: <171405.patch.9b66787cbf89@nixpkgs.nixlore.dev>
References: <171405@nixpkgs.nixlore.dev> <171405.patch.9b66787cbf89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171405#discussion_r1044947475
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-hcaptcha/default.nix b/pkgs/development/python-modules/django-hcaptcha/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "06kcrcm24q21k6anhbc5wkhn3ky5488k09gqfan6ay691jprwldj";
> +  };
> +
> +  # Requires hCaptcha credentials
> +  doCheck = false;

Please add a pythonImportsCheck
