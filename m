From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ploticus: Fix PREFAB settings, add test
Date: Sat, 18 Feb 2023 18:11:28 +0000
Message-ID: <216926.rc1111068070@nixpkgs.nixlore.dev>
In-Reply-To: <216926.rc1111060422@nixpkgs.nixlore.dev>
References: <216926@nixpkgs.nixlore.dev> <216926.rc1111060422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216926#discussion_r1111068070
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/ploticus/default.nix b/pkgs/tools/graphics/ploticus/default.nix
> @@ -44,6 +43,8 @@ stdenv.mkDerivation rec {
>  
>    preBuild = ''
>      cd src
> +    # Set the location of the PREFABS directory.

It is probably better since sed does not report failure to match.
