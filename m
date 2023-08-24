From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyxlsb: init at 1.0.10
Date: Thu, 24 Aug 2023 01:19:26 +0000
Message-ID: <247906.rc1303683890@nixpkgs.nixlore.dev>
In-Reply-To: <247906.patch.2be777b47fa5@nixpkgs.nixlore.dev>
References: <247906@nixpkgs.nixlore.dev> <247906.patch.2be777b47fa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247906#discussion_r1303683890
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyxlsb/default.nix b/pkgs/development/python-modules/pyxlsb/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    inherit pname version;
> +    sha256 = "sha256-gGLR6oYm0/GYDosc/pGkSDdHRJJC7LYQE7wt+FQ19oU=";
> +  };
> +
> +  meta = with lib; {
> +    description = "Excel 2007-2010 Binary Workbook (xlsb) parser";
> +    homepage = "https://github.com/willtrnr/pyxlsb";
> +    license = licenses.lgpl3;

Per [this announcement](https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206) on Discourse, `lgpl3` is deprecated. I see in setup.py that  `license='LGPLv3+'` so this will be `licenses.lgpl3Plus`.
