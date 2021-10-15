From: "GustavoPeredo" <GustavoPeredo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] preload: init at 0.6.4
Date: Fri, 15 Oct 2021 13:13:31 +0000
Message-ID: <141583.rc729807523@nixpkgs.nixlore.dev>
In-Reply-To: <141583.rc728498735@nixpkgs.nixlore.dev>
References: <141583@nixpkgs.nixlore.dev> <141583.rc728498735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141583#discussion_r729807523
X-GitHub-Login: GustavoPeredo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33271,4 +33271,6 @@ with pkgs;
>    zthrottle = callPackage ../tools/misc/zthrottle { };
>  
>    zktree = callPackage ../applications/misc/zktree {};
> +
> +  preload = callPackage ../misc/preload {};

Done
