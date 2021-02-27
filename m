From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: add support for debuginfod
Date: Sat, 27 Feb 2021 22:37:07 +0000
Message-ID: <112455.rc584199774@nixpkgs.nixlore.dev>
In-Reply-To: <112455@nixpkgs.nixlore.dev>
References: <112455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112455#discussion_r584199774
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/elfutils/default.nix b/pkgs/development/tools/misc/elfutils/default.nix
> @@ -52,17 +54,25 @@ stdenv.mkDerivation rec {
>      })
>    ] ++ lib.optional stdenv.hostPlatform.isMusl [ ./musl-error_h.patch ];
>  
> +  outputs = [ "bin" "dev" "out" "man" ];

This change might trigger the rebuilds.
