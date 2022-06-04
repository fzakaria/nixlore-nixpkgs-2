From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vvvvvv: init at 2.3.6
Date: Sat, 04 Jun 2022 10:34:44 +0000
Message-ID: <176140.rc889514982@nixpkgs.nixlore.dev>
In-Reply-To: <176140.patch.2fd3e6928e18@nixpkgs.nixlore.dev>
References: <176140@nixpkgs.nixlore.dev> <176140.patch.2fd3e6928e18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176140#discussion_r889514982
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/vvvvvv/default.nix b/pkgs/games/vvvvvv/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    url = https://thelettervsixtim.es/makeandplay/data.zip;
> +    name = "data.zip";
> +    sha256 = "sha256-b6483sBgYtBYJ9QYHEOBU/PqOQBDekTbc7zSl5n+V+A=";
> +  };
> +
> +  cmakeFlags = [ "-DBUNDLE_DEPENDENCIES=OFF" ] ++ lib.optional makeAndPlay "-DMAKEANDPLAY=ON";
> +
> +  nativeBuildInputs = [ cmake makeWrapper copyDesktopItems pkgconfig ];

```suggestion
  nativeBuildInputs = [ cmake makeWrapper copyDesktopItems pkg-config ];
```
