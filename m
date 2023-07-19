From: "nova-r" <nova-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] valeronoi: init at 0.1.9
Date: Wed, 19 Jul 2023 18:09:27 +0000
Message-ID: <244342.rc1268473515@nixpkgs.nixlore.dev>
In-Reply-To: <244342.rc1268393327@nixpkgs.nixlore.dev>
References: <244342@nixpkgs.nixlore.dev> <244342.rc1268393327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244342#discussion_r1268473515
X-GitHub-Login: nova-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/valeronoi/default.nix b/pkgs/tools/misc/valeronoi/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    qtsvg
> +  ];
> +
> +  nativeBuildInputs = [
> +    boost
> +    cgal
> +    cmake
> +    openssl

I've moved cgal to buildInputs, as the package does not build without this. 

It seems that building and executing the binary still works without openssl,so i have removed it.
