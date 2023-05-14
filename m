From: "flemzord" <flemzord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moon: v1.5.1
Date: Sun, 14 May 2023 07:48:06 +0000
Message-ID: <229867.rc1193093745@nixpkgs.nixlore.dev>
In-Reply-To: <229867.rc1193091462@nixpkgs.nixlore.dev>
References: <229867@nixpkgs.nixlore.dev> <229867.rc1193091462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229867#discussion_r1193093745
X-GitHub-Login: flemzord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/moon/default.nix b/pkgs/development/tools/build-managers/moon/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    hash = "sha256-TA27e0W0XSOC326lnO/mSlJNLGn6roJhd1CrQadWb/U=";
> +  };
> +
> +  cargoHash = "sha256-Q044nxI6VGGal9I31VuZeGLho4KIz/Rzg4Lrn1prj4Y=";
> +
> +  RUSTFLAGS = "-C strip=symbols";
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [ Security SystemConfiguration ];

Thanks !
