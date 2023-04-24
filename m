From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tauon: Add Darwin support
Date: Mon, 24 Apr 2023 21:37:52 +0000
Message-ID: <228027.rc1175805217@nixpkgs.nixlore.dev>
In-Reply-To: <228027.patch.b9ba5d3e7e09@nixpkgs.nixlore.dev>
References: <228027@nixpkgs.nixlore.dev> <228027.patch.b9ba5d3e7e09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228027#discussion_r1175805217
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tauon/default.nix b/pkgs/applications/audio/tauon/default.nix
> @@ -82,7 +83,7 @@ stdenv.mkDerivation rec {
>      opusfile
>      pango
>      wavpack
> -  ];
> +  ] ++ lib.optionals stdenv.isDarwin [ clang ];

I guess this is not necessary.
