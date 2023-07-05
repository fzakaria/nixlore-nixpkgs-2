From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fallout2-ce: init at 1.2.0
Date: Wed, 05 Jul 2023 11:41:54 +0000
Message-ID: <239451.rc1252984362@nixpkgs.nixlore.dev>
In-Reply-To: <239451.patch.8f17339e9970@nixpkgs.nixlore.dev>
References: <239451@nixpkgs.nixlore.dev> <239451.patch.8f17339e9970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239451#discussion_r1252984362
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fallout2-ce/default.nix b/pkgs/games/fallout2-ce/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-+N4jhmxBX6z48kaU0jm90OKhguHlggT3OF9uuyY0EV0=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ SDL2 zlib ];
> +  hardeningDisable = [ "format" ];
> +  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=RelWithDebInfo" ];

```suggestion
  cmakeBuildType = "RelWithDebInfo";
```
