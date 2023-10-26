From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sqids: init at 0.3.0
Date: Thu, 26 Oct 2023 21:09:35 +0000
Message-ID: <257352.rc1373817916@nixpkgs.nixlore.dev>
In-Reply-To: <257352.rc1349434738@nixpkgs.nixlore.dev>
References: <257352@nixpkgs.nixlore.dev> <257352.rc1349434738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257352#discussion_r1373817916
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqids/default.nix b/pkgs/development/python-modules/sqids/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    setuptools-scm
> +  ];
> +
> +  doCheck = true;
> +

Fixed in #263651.
