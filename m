From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Reduce netboot image
Date: Wed, 21 Jan 2026 11:59:24 +0000
Message-ID: <171666.rc2712252519@nixpkgs.nixlore.dev>
In-Reply-To: <171666.patch.f75176a102f8@nixpkgs.nixlore.dev>
References: <171666@nixpkgs.nixlore.dev> <171666.patch.f75176a102f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171666#discussion_r2712252519
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnet/default.nix b/pkgs/development/libraries/libnet/default.nix
> @@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
>      hash = "sha256-P3LaDMMNPyEnA8nO1Bm7H0mW/hVBr0cFdg+p2JmWcGI=";
>    };
>  
> +  outputs = [ "out" "doc" ];

Was done more thoroughly in:

- https://github.com/NixOS/nixpkgs/pull/469339
