From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gstreamer: 1.16.2 -> 1.18.0
Date: Fri, 23 Oct 2020 05:39:55 +0000
Message-ID: <99345.rc510621896@nixpkgs.nixlore.dev>
In-Reply-To: <99345.patch.0672de5b894a@nixpkgs.nixlore.dev>
References: <99345@nixpkgs.nixlore.dev> <99345.patch.0672de5b894a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99345#discussion_r510621896
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/libav/default.nix b/pkgs/development/libraries/gstreamer/libav/default.nix
> @@ -37,6 +37,15 @@ stdenv.mkDerivation rec {
>      libav
>    ];
>  
> +  mesonFlags = [
> +    "-Ddoc=disabled" # `hotdoc` not packaged in nixpkgs as of writing
> +    ];

```suggestion
  ];
```
