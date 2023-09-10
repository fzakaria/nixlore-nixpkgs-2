From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] howdy: init at 2.6.1
Date: Sun, 10 Sep 2023 09:25:49 +0000
Message-ID: <254359.rc1320732029@nixpkgs.nixlore.dev>
In-Reply-To: <254359.rc1320730553@nixpkgs.nixlore.dev>
References: <254359@nixpkgs.nixlore.dev> <254359.rc1320730553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254359#discussion_r1320732029
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5670,6 +5670,8 @@ with pkgs;
>  
>    hopper = qt5.callPackage ../development/tools/analysis/hopper { };
>  
> +  howdy = callPackage ../tools/system/howdy { };

fixed in https://github.com/NixOS/nixpkgs/pull/254359/commits/a380ae22eb402f65415e278e41f0e3dc8bd20b5f
