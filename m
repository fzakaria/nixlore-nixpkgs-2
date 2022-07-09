From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnubg: Fix build
Date: Sat, 09 Jul 2022 01:54:05 +0000
Message-ID: <180748.rc917206275@nixpkgs.nixlore.dev>
In-Reply-To: <180748.patch.a20d537e7bef@nixpkgs.nixlore.dev>
References: <180748@nixpkgs.nixlore.dev> <180748.patch.a20d537e7bef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180748#discussion_r917206275
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gnubg/default.nix b/pkgs/games/gnubg/default.nix
> @@ -9,7 +9,8 @@ stdenv.mkDerivation rec {
>      sha256 = "11xwhcli1h12k6rnhhyq4jphzrhfik7i8ah3k32pqw803460n6yf";
>    };
>  
> -  nativeBuildInputs = [ pkg-config python3 glib ];
> +  nativeBuildInputs = [ pkg-config python glib ];
> +
>    buildInputs = [  gtk2 readline ];

```suggestion
  buildInputs = [ gtk2 readline ];
```
