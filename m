From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3.pkgs.scancode-toolkit: init at 21.3.31
Date: Wed, 21 Apr 2021 16:45:39 +0000
Message-ID: <120009.rc617715763@nixpkgs.nixlore.dev>
In-Reply-To: <120009.patch.8c53f702cc84@nixpkgs.nixlore.dev>
References: <120009@nixpkgs.nixlore.dev> <120009.patch.8c53f702cc84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120009#discussion_r617715763
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typecode/libmagic.nix b/pkgs/development/python-modules/typecode/libmagic.nix
> @@ -0,0 +1,52 @@
> [...]
> +    repo = "scancode-plugins";
> +    rev = "v${version}";
> +    sha256 = "xnUGDMS34iMVMGo/nZwRarGzzbj3X4Rt+YHvvKpmy6A=";
> +  };
> +
> +  postPatch = ''
> +    cd builtins/typecode_libmagic-linux
> +  '';

Use `sourceRoot`.
