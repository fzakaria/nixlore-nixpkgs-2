From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osrm-backend: support for mac
Date: Fri, 07 Apr 2023 11:17:51 +0000
Message-ID: <225008.rc1160635369@nixpkgs.nixlore.dev>
In-Reply-To: <225008.patch.8ca6b762bf60@nixpkgs.nixlore.dev>
References: <225008@nixpkgs.nixlore.dev> <225008.patch.8ca6b762bf60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225008#discussion_r1160635369
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/luabind/default.nix b/pkgs/development/libraries/luabind/default.nix
> @@ -1,25 +1,25 @@
> [...]
> -    rev = "v${version}";
> -    sha256 = "sha256-sK1ca2Oj9yXdmxyXeDO3k8YZ1g+HxIXLhvdTWdPDdag=";
> +    rev = "49814f6b47ed99e273edc5198a6ebd7fa19e813a";
> +    sha256 = "sha256-JcOsoQHRvdzF2rsZBW6egOwIy7+7C4wy0LiYmbV590Q";
>    };
>  
> -  patches = [ ./0.9.1_modern_boost_fix.patch ./0.9.1_boost_1.57_fix.patch ./0.9.1_discover_luajit.patch ];
> +  # patches = [ ./0.9.1_modern_boost_fix.patch ./0.9.1_boost_1.57_fix.patch ./0.9.1_discover_luajit.patch ./0.9.1_darwin_dylib.patch ];

The unused patches can be deleted?

And any reason to keep the commented out code (`# patches = ...`) here?
