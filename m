From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twiggy: init at 0.7.0
Date: Tue, 02 Aug 2022 12:47:38 +0000
Message-ID: <184584.rc935543046@nixpkgs.nixlore.dev>
In-Reply-To: <184584.patch.6213fe5f7fce@nixpkgs.nixlore.dev>
References: <184584@nixpkgs.nixlore.dev> <184584.patch.6213fe5f7fce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184584#discussion_r935543046
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35692,6 +35692,8 @@ with pkgs;
>  
>    yabasic = callPackage ../development/interpreters/yabasic { };
>  
> +  twiggy = callPackage ../development/tools/twiggy { };

I guess this has to be added to the correct alphabetically sorted position?
