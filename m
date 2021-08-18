From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.rsvg: fix build
Date: Wed, 18 Aug 2021 09:37:00 +0000
Message-ID: <134374.rc691072510@nixpkgs.nixlore.dev>
In-Reply-To: <134374.rc690051525@nixpkgs.nixlore.dev>
References: <134374@nixpkgs.nixlore.dev> <134374.rc690051525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134374#discussion_r691072510
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -412,6 +412,7 @@ let
>      odbc = [ pkgs.pkg-config ];
>      openssl = [ pkgs.pkg-config ];
>      pdftools = [ pkgs.pkg-config ];
> +    rsvg = [ pkgs.pkg-config pkgs.librsvg.dev ];

The second pr simply seems to ignore the fact that it is incorrect.
