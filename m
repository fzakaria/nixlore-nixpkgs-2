From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blender: Switch to OpenColorIO 2.x
Date: Sun, 20 Jun 2021 10:09:37 +0000
Message-ID: <127522.rc654911008@nixpkgs.nixlore.dev>
In-Reply-To: <127522.rc654890522@nixpkgs.nixlore.dev>
References: <127522@nixpkgs.nixlore.dev> <127522.rc654890522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127522#discussion_r654911008
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pystring/default.nix b/pkgs/development/libraries/pystring/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = "pystring";
> +    rev = "v${version}";
> +    sha256 = "1w31pjiyshqgk6zd6m3ab3xfgb0ribi77r6fwrry2aw8w1adjknf";
> +  };
> +
> +  nativeBuildInputs = [ libtool ];
> +
> +  patches = [ ./makefile.patch ];

> Dated 2020-11-20, where does it come from?

https://github.com/archlinux/svntogit-community/blob/packages/pystring/trunk/makefile.patch

+1 on `fetchpatch`ing that instead.
