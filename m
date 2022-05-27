From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfs3g: 2021.8.22 -> 2022.5.17
Date: Fri, 27 May 2022 17:24:23 +0000
Message-ID: <174736.rc883805964@nixpkgs.nixlore.dev>
In-Reply-To: <174736.patch.58d2ebb2831f@nixpkgs.nixlore.dev>
References: <174736@nixpkgs.nixlore.dev> <174736.patch.58d2ebb2831f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174736#discussion_r883805964
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ntfs-3g/default.nix b/pkgs/tools/filesystems/ntfs-3g/default.nix
> @@ -1,30 +1,33 @@
> [...]
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "ntfs3g";
> -  version = "2021.8.22";
> +  version = "2022.5.17";
>  
>    outputs = [ "out" "dev" "man" "doc" ];

src is normally put here.
