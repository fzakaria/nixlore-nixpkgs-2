From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] python3.pkgs.django-bower: init at 5.2.0
Date: Sun, 16 Apr 2023 00:40:48 +0000
Message-ID: <226345.rc1167672943@nixpkgs.nixlore.dev>
In-Reply-To: <226345.patch.1efd184fa09f@nixpkgs.nixlore.dev>
References: <226345@nixpkgs.nixlore.dev> <226345.patch.1efd184fa09f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226345#discussion_r1167672943
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/invoicegenerator/default.nix b/pkgs/development/python-modules/invoicegenerator/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    hash = "sha256-NrsDeABxaKaEF7RdPH3Kj0eyzgm087qgv0otiyGkYgQ=";
> +  };
> +
> +  # Remove dependency: qrplatba
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace "\"qrplatba>=0.3.3\"," ""
> +  '';

Why do we remove that?
