From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Upgrade Nexus from 3.45.0-01 to 3.52.0-01
Date: Fri, 30 Jun 2023 08:36:37 +0000
Message-ID: <228564.rc1247598465@nixpkgs.nixlore.dev>
In-Reply-To: <228564.rc1247558815@nixpkgs.nixlore.dev>
References: <228564@nixpkgs.nixlore.dev> <228564.rc1247558815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228564#discussion_r1247598465
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/repository-managers/nexus/default.nix b/pkgs/development/tools/repository-managers/nexus/default.nix
> @@ -2,11 +2,11 @@
> [...]
> -  version = "3.45.0-01";
> +  version = "3.52.0-01";
>  
>    src = fetchurl {
> -    url = "https://sonatype-download.global.ssl.fastly.net/nexus/3/nexus-${version}-unix.tar.gz";
> -    hash = "sha256-ISTORslFPgFt0kEKK17fpBXi3yAMwgm6qDnk33V2wa0=";
> +    url = "https://download.sonatype.com/nexus/3/nexus-${version}-unix.tar.gz";
> +    sha256 = "19gk79mjfhalsnr7hd20z4pzxbfx0jwchna0ih4da1nn5sxncxzq";

Ah yeah you right, I missed that. Usually we want to use hash with a self describing hash like before. They have the same effect, hash is just the preferred thing in nixpkgs.
