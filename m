From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: 1.7.6.post1 -> 2.0.1
Date: Wed, 10 Nov 2021 11:33:50 +0000
Message-ID: <144253.rc746502178@nixpkgs.nixlore.dev>
In-Reply-To: <144253.rc745790365@nixpkgs.nixlore.dev>
References: <144253@nixpkgs.nixlore.dev> <144253.rc745790365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144253#discussion_r746502178
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/chemistry/cppe/default.nix b/pkgs/development/libraries/science/chemistry/cppe/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  cmakeFlags = [ "-DCMAKE_INSTALL_LIBDIR=lib" ];
> +
> +  meta = with lib; {
> +    description = "C++ and Python library for Polarizable Embedding";
> +    homepage = "https://github.com/maxscheurer/cppe";
> +    license = licenses.lgpl3Only;
> +    platforms = platforms.linux;

Alrighty, changed it to `platforms.unix`, as there is no reason it would be tied to specific architecture.
