From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hpe-ltfs: fix build
Date: Sat, 06 Nov 2021 18:39:32 +0000
Message-ID: <144855.rc744155492@nixpkgs.nixlore.dev>
In-Reply-To: <144855.patch.4079374c6092@nixpkgs.nixlore.dev>
References: <144855@nixpkgs.nixlore.dev> <144855.patch.4079374c6092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144855#discussion_r744155492
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/hpe-ltfs/default.nix b/pkgs/tools/backup/hpe-ltfs/default.nix
> @@ -13,10 +13,12 @@ stdenv.mkDerivation rec {
>  
>    sourceRoot = "source/ltfs";
>  
> +  patches = [ ./remove-sysctl.patch ];

do you mind adding a comment as to why this necessary. Essentially your PR description would suffice.
