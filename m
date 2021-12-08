From: "AdsonCicilioti" <AdsonCicilioti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Bibata cursors update
Date: Wed, 08 Dec 2021 01:47:27 +0000
Message-ID: <149496.rc764489604@nixpkgs.nixlore.dev>
In-Reply-To: <149496.rc764487617@nixpkgs.nixlore.dev>
References: <149496@nixpkgs.nixlore.dev> <149496.rc764487617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149496#discussion_r764489604
X-GitHub-Login: AdsonCicilioti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clickgen/default.nix b/pkgs/development/python-modules/clickgen/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  postInstall = ''
> +    install -m644 clickgen/xcursorgen.so $out/${python.sitePackages}/clickgen/xcursorgen.so
> +  '';
> +
> +  # Tests fail with ${bitmap_error}.
> +  # Application works normally if tests are disabled
> +  doCheck = false;

Ok! That's work fine
