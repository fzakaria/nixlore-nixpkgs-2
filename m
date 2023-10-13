From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] migra: init at 3.0.1647431138
Date: Fri, 13 Oct 2023 23:25:40 +0000
Message-ID: <253004.rc1358955377@nixpkgs.nixlore.dev>
In-Reply-To: <253004@nixpkgs.nixlore.dev>
References: <253004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253004#discussion_r1358955377
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -727,6 +727,8 @@ with pkgs;
>  
>    mix2nix = callPackage ../development/tools/mix2nix { };
>  
> +  migra = callPackage ../tools/misc/migra { };

Please move the package to `pkgs/by-name/mi/migra/package.nix`, so that this line can be removed.
