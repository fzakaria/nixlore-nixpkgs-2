From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] Support more FUSE packages on Darwin
Date: Thu, 01 Apr 2021 19:01:18 +0000
Message-ID: <118269.rc605881205@nixpkgs.nixlore.dev>
In-Reply-To: <118269.patch.ee18ceae8a7c@nixpkgs.nixlore.dev>
References: <118269@nixpkgs.nixlore.dev> <118269.patch.ee18ceae8a7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118269#discussion_r605881205
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/aefs/default.nix b/pkgs/tools/filesystems/aefs/default.nix
> @@ -8,12 +8,24 @@ stdenv.mkDerivation rec {
>      sha256 = "167hp58hmgdavg2mqn5dx1xgq24v08n8d6psf33jhbdabzx6a6zq";
>    };
>  
> +  patches = [ ./fix-darwin-build.patch ];

Can we fetch the patch instead?
