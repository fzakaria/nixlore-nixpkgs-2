From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airshipper: 0.7.0 -> 0.10.0
Date: Tue, 06 Dec 2022 03:53:55 +0000
Message-ID: <204725.rc1040423093@nixpkgs.nixlore.dev>
In-Reply-To: <204725.patch.33ec7bf54fcf@nixpkgs.nixlore.dev>
References: <204725@nixpkgs.nixlore.dev> <204725.patch.33ec7bf54fcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204725#discussion_r1040423093
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/airshipper/default.nix b/pkgs/games/airshipper/default.nix
> @@ -68,7 +63,7 @@ rustPlatform.buildRustPackage rec {
>          libXcursor
>        ];
>      in
> -    ''
> +      ''

this doesn't seem right
```suggestion
    ''
```
