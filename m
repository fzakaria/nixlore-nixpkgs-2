From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] go,goBuildModules: bump default go version to 1.18
Date: Thu, 30 Jun 2022 06:00:29 +0000
Message-ID: <179622.rc910636894@nixpkgs.nixlore.dev>
In-Reply-To: <179622.patch.bd2d654f81f2@nixpkgs.nixlore.dev>
References: <179622@nixpkgs.nixlore.dev> <179622.patch.bd2d654f81f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179622#discussion_r910636894
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1007,7 +1007,9 @@ with pkgs;
>  
>    addic7ed-cli = callPackage ../tools/misc/addic7ed-cli { };
>  
> -  addlicense = callPackage ../tools/misc/addlicense { };
> +  addlicense = callPackage ../tools/misc/addlicense {

fixed by https://github.com/NixOS/nixpkgs/pull/179666
