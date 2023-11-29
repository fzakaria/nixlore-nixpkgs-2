From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/overseerr: init at 1.32.5
Date: Wed, 29 Nov 2023 23:23:41 +0000
Message-ID: <232915.rc1409983968@nixpkgs.nixlore.dev>
In-Reply-To: <232915.patch.a26f1ceb013d@nixpkgs.nixlore.dev>
References: <232915@nixpkgs.nixlore.dev> <232915.patch.a26f1ceb013d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232915#discussion_r1409983968
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25651,6 +25651,8 @@ with pkgs;
>  
>    osrm-backend = callPackage ../servers/osrm-backend { };
>  
> +  overseerr = callPackage ../servers/overseerr { };

Not a blocker, but consider putting the package in [`pkgs/by-name`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name). That's where most new packages go these days.
