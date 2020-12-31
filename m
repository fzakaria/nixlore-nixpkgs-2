From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sip_5: init at 5.5.0
Date: Thu, 31 Dec 2020 14:22:47 +0000
Message-ID: <108041.rc550493026@nixpkgs.nixlore.dev>
In-Reply-To: <108041.patch.6347fdf07101@nixpkgs.nixlore.dev>
References: <108041@nixpkgs.nixlore.dev> <108041.patch.6347fdf07101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108041#discussion_r550493026
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/5.x.nix b/pkgs/development/python-modules/pyqt/5.x.nix
> @@ -15,18 +15,21 @@ let
> [...]
> -      cat << EOF > $out/${python.sitePackages}/PyQt5/__init__.py
> -      from pkgutil import extend_path
> -      __path__ = extend_path(__path__, __name__)
> -      EOF
> -    '';
> -  });
> +  sip = pythonPackages.sip5;
> +

```suggestion
```
I think this is unused.
