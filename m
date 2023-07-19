From: "nova-r" <nova-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] valeronoi: init at 0.1.9
Date: Wed, 19 Jul 2023 19:19:28 +0000
Message-ID: <244342.rc1268564445@nixpkgs.nixlore.dev>
In-Reply-To: <244342.rc1268521597@nixpkgs.nixlore.dev>
References: <244342@nixpkgs.nixlore.dev> <244342.rc1268521597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244342#discussion_r1268564445
X-GitHub-Login: nova-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/valeronoi/default.nix b/pkgs/tools/misc/valeronoi/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    mpfr
> +    qtbase
> +    qtimageformats
> +    qtsvg
> +  ];
> +
> +  nativeBuildInputs = [
> +    boost

i've moved boost to buildInputs and it still works :)
