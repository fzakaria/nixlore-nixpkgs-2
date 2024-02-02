From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trrntzip: init at 1.1
Date: Fri, 02 Feb 2024 03:10:25 +0000
Message-ID: <253132.rc1475469829@nixpkgs.nixlore.dev>
In-Reply-To: <253132@nixpkgs.nixlore.dev>
References: <253132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253132#discussion_r1475469829
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13927,6 +13927,8 @@ with pkgs;
>  
>    torrent7z = callPackage ../tools/archivers/torrent7z { };
>  
> +  trrntzip = callPackage ../tools/archivers/trrntzip { };

I think the package should be moved to `pkgs/by-name/tr/trrntzip/package.nix`
