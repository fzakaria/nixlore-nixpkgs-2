From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postman: add openssl dependency
Date: Sun, 24 Sep 2023 19:07:42 +0000
Message-ID: <257123.rc1335231797@nixpkgs.nixlore.dev>
In-Reply-To: <257123.patch.d12ac2ce8033@nixpkgs.nixlore.dev>
References: <257123@nixpkgs.nixlore.dev> <257123.patch.d12ac2ce8033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257123#discussion_r1335231797
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/postman/linux.nix b/pkgs/development/web/postman/linux.nix
> @@ -119,7 +124,7 @@ stdenv.mkDerivation rec {
>      xorg.libxshmfence
>    ];
>  
> -  nativeBuildInputs = [ wrapGAppsHook copyDesktopItems ];
> +  nativeBuildInputs = [ wrapGAppsHook copyDesktopItems  ];

Unrelated and unwanted whitespace change.
