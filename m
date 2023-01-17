From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpc: drop obsolete FreeBSD patch
Date: Tue, 17 Jan 2023 20:14:37 +0000
Message-ID: <211279.rc1072754670@nixpkgs.nixlore.dev>
In-Reply-To: <211279.patch.b6e3185a5db5@nixpkgs.nixlore.dev>
References: <211279@nixpkgs.nixlore.dev> <211279.patch.b6e3185a5db5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211279#discussion_r1072754670
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/miniupnpc/default.nix b/pkgs/tools/networking/miniupnpc/default.nix
> @@ -15,8 +15,6 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ cmake ];
>  
> -  patches = lib.optional stdenv.isFreeBSD ./freebsd.patch;

shouldn't we also remove the file from the tree?
