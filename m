From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Upgrade Nexus from 3.45.0-01 to 3.52.0-01
Date: Fri, 30 Jun 2023 07:56:47 +0000
Message-ID: <228564.rc1247558815@nixpkgs.nixlore.dev>
In-Reply-To: <228564.patch.fd42e1630e8e@nixpkgs.nixlore.dev>
References: <228564@nixpkgs.nixlore.dev> <228564.patch.fd42e1630e8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228564#discussion_r1247558815
X-GitHub-Login: zaninime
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

Any reason for the switch back to the `sha256` hash style? I think the SRI-hash is the way forward. Not a blocker anyway.
