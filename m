From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] Python: be explicit on whether it is python2 or python3 that is used
Date: Thu, 25 Mar 2021 19:10:15 +0000
Message-ID: <117593.rc601770890@nixpkgs.nixlore.dev>
In-Reply-To: <117593.patch.c85a64002c62@nixpkgs.nixlore.dev>
References: <117593@nixpkgs.nixlore.dev> <117593.patch.c85a64002c62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117593#discussion_r601770890
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gnubg/default.nix b/pkgs/games/gnubg/default.nix
> @@ -9,8 +9,10 @@ stdenv.mkDerivation {
>      sha256 = "11xwhcli1h12k6rnhhyq4jphzrhfik7i8ah3k32pqw803460n6yf";
>    };
>  
> -  nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ python glib gtk2 readline ];
> +  nativeBuildInputs = [ pkg-config python3 glib ];
> +  buildInputs = [  gtk2 readline ];

```suggestion
  buildInputs = [ gtk2 readline ];
```
