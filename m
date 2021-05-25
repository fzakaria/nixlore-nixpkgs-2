From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inkscape: 1.0.2 -> 1.1
Date: Tue, 25 May 2021 16:58:31 +0000
Message-ID: <124333.rc638990514@nixpkgs.nixlore.dev>
In-Reply-To: <124333.patch.ff8752a60361@nixpkgs.nixlore.dev>
References: <124333@nixpkgs.nixlore.dev> <124333.patch.ff8752a60361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124333#discussion_r638990514
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lib2geom/default.nix b/pkgs/development/libraries/lib2geom/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  cmakeFlags = [
> +    "-DCMAKE_SKIP_BUILD_RPATH=OFF" # for tests
> +    "-DBUILD_SHARED_LIBS=ON"
> +  ];
> +
> +  doCheck = true;
> +
> +  meta = with stdenv.lib; {

`stdenv.lib` has been deprecated in favour of just `lib`.
