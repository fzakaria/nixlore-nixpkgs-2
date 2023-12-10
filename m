From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: Remove dev dependencies from closure
Date: Sun, 10 Dec 2023 12:59:28 +0000
Message-ID: <179962.rc1421746167@nixpkgs.nixlore.dev>
In-Reply-To: <179962.rc1421441179@nixpkgs.nixlore.dev>
References: <179962@nixpkgs.nixlore.dev> <179962.rc1421441179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179962#discussion_r1421746167
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psycopg/default.nix b/pkgs/development/python-modules/psycopg/default.nix
> @@ -87,6 +87,10 @@ let
>        tomli
>      ];
>  
> +    buildInputs = [
> +      postgresql
> +    ];

Added a comment.
