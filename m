From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Sat, 02 Jul 2022 14:49:09 +0000
Message-ID: <175649.rc912369999@nixpkgs.nixlore.dev>
In-Reply-To: <175649.rc909494568@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev> <175649.rc909494568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#discussion_r912369999
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -471,13 +489,13 @@ lib.extendDerivation
>         args = [ "-c" "export > $out" ];
>       });
>  
> -     inherit meta passthru overrideAttrs;
> +     inherit meta passthru env overrideAttrs;

Makes sense, applied.
