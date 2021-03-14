From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hashlink: init at 1.11
Date: Sun, 14 Mar 2021 16:52:32 +0000
Message-ID: <116321.rc593929299@nixpkgs.nixlore.dev>
In-Reply-To: <116321.patch.1051ee5493f4@nixpkgs.nixlore.dev>
References: <116321@nixpkgs.nixlore.dev> <116321.patch.1051ee5493f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116321#discussion_r593929299
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/hashlink/default.nix b/pkgs/development/compilers/hashlink/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    owner = "HaxeFoundation";
> +    repo = "hashlink";
> +    rev = version;
> +    sha256 = "sha256-Mw0AMPK4fdaAdq+BjnFDpo0B9qhTrecD8roLA/JF/a0=";
> +  };
> +
> +  buildInputs =
> +    [ libpng libjpeg_turbo libvorbis SDL2 mesa_glu mbedtls openal libuv ];

```suggestion
  buildInputs = [ libpng libjpeg_turbo libvorbis SDL2 mesa_glu mbedtls openal libuv ];
```
