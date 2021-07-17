From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openexr_3: init at 3.0.5
Date: Sat, 17 Jul 2021 20:59:59 +0000
Message-ID: <130150.rc671743126@nixpkgs.nixlore.dev>
In-Reply-To: <130150.patch.4449a20ae134@nixpkgs.nixlore.dev>
References: <130150@nixpkgs.nixlore.dev> <130150.patch.4449a20ae134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130150#discussion_r671743126
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/imath/default.nix b/pkgs/development/libraries/imath/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = with lib; {
> +    description = "Imath is a C++ and python library of 2D and 3D vector, matrix, and math operations for computer graphics";
> +    homepage = "https://github.com/AcademySoftwareFoundation/Imath";
> +    license = licenses.bsd3;
> +    platforms = platforms.all;

Missing maintainer.
