From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lunar-client: init at version 2.4.0
Date: Fri, 13 Nov 2020 08:25:00 +0000
Message-ID: <103229.rc522786797@nixpkgs.nixlore.dev>
In-Reply-To: <103229.patch.660864eb6f93@nixpkgs.nixlore.dev>
References: <103229@nixpkgs.nixlore.dev> <103229.patch.660864eb6f93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103229#discussion_r522786797
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5112,6 +5112,8 @@ in
>  
>    ltwheelconf = callPackage ../applications/misc/ltwheelconf { };
>  
> +  lunar-client = callPackage ../games/lunar-client {};
> +

Whoops, this needs to go in the lunar-client commit as well - together with the actual package code. Terribly sorry for missing this! :sweat:
