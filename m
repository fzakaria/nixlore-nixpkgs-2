From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] `__cleanAttrs`: Clean packages that don't expose all internals
Date: Fri, 24 Feb 2023 10:57:54 +0000
Message-ID: <217243.rc1116825731@nixpkgs.nixlore.dev>
In-Reply-To: <217243.patch.b2c0a997ebe2@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev> <217243.patch.b2c0a997ebe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243#discussion_r1116825731
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hello/default.nix b/pkgs/applications/misc/hello/default.nix
> @@ -18,6 +18,8 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    doCheck = true;
>  
> +  __cleanAttrs = true;

then we should also not set it here
