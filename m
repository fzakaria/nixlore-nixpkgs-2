From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add freeciv service
Date: Fri, 25 Dec 2020 21:28:00 +0000
Message-ID: <104460.rc548913352@nixpkgs.nixlore.dev>
In-Reply-To: <104460.patch.a9383489204c@nixpkgs.nixlore.dev>
References: <104460@nixpkgs.nixlore.dev> <104460.patch.a9383489204c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104460#discussion_r548913352
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/freeciv/default.nix b/pkgs/games/freeciv/default.nix
> @@ -28,7 +28,8 @@ in stdenv.mkDerivation rec {
>      done
>    '';
>  
> -  nativeBuildInputs = [ autoreconfHook pkgconfig ];
> +  nativeBuildInputs = [ autoreconfHook pkgconfig ]

```suggestion
  nativeBuildInputs = [ autoreconfHook pkg-config ]
```
