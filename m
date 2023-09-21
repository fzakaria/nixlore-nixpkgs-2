From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-coreutils-noprefix: init at 0.0.20
Date: Thu, 21 Sep 2023 22:16:38 +0000
Message-ID: <256510.rc1333652261@nixpkgs.nixlore.dev>
In-Reply-To: <256510.patch.544a62c5a52f@nixpkgs.nixlore.dev>
References: <256510@nixpkgs.nixlore.dev> <256510.patch.544a62c5a52f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256510#discussion_r1333652261
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7798,6 +7798,8 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Security;
>    };
>  
> +  uutils-coreutils-noprefix = uutils-coreutils.override { prefix = ""; };

Does `prefix = null` work?

https://github.com/NixOS/nixpkgs/blob/05a907557826942cdf601c96d3dea0e8d4924491/pkgs/tools/misc/uutils-coreutils/default.nix#L39
