From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uhd: build with utils by default
Date: Fri, 06 Oct 2023 09:37:13 +0000
Message-ID: <258968.rc1348484584@nixpkgs.nixlore.dev>
In-Reply-To: <258968.patch.2c9957e42f2e@nixpkgs.nixlore.dev>
References: <258968@nixpkgs.nixlore.dev> <258968.patch.2c9957e42f2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258968#discussion_r1348484584
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20470,6 +20470,7 @@ with pkgs;
>  
>    uhd3_5 = callPackage ../applications/radio/uhd/3.5.nix { };
>    uhd = callPackage ../applications/radio/uhd { };
> +  uhdMinimal = callPackage ../applications/radio/uhd { enableUtils = false; };

Could you use `.override` please?
