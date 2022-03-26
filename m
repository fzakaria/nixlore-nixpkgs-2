From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qwt: 6.1 -> 6.2
Date: Sat, 26 Mar 2022 13:15:52 +0000
Message-ID: <165335.rc835763992@nixpkgs.nixlore.dev>
In-Reply-To: <165335.patch.f405c5987407@nixpkgs.nixlore.dev>
References: <165335@nixpkgs.nixlore.dev> <165335.patch.f405c5987407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165335#discussion_r835763992
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/linssid/default.nix b/pkgs/applications/networking/linssid/default.nix
> @@ -10,12 +10,12 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ pkg-config qmake wrapQtAppsHook ];
> -  buildInputs = [ qtbase qtsvg boost qwt ];
> +  buildInputs = [ qtbase qtsvg boost libsForQt5.qwt6_1 ];

```suggestion
  buildInputs = [ qtbase qtsvg boost qwt6_1 ];
```
same as caneda
