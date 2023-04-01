From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.meraki: init at 1.30.0
Date: Sat, 01 Apr 2023 14:24:42 +0000
Message-ID: <222268.rc1155117633@nixpkgs.nixlore.dev>
In-Reply-To: <222268.rc1152326407@nixpkgs.nixlore.dev>
References: <222268@nixpkgs.nixlore.dev> <222268.rc1152326407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222268#discussion_r1155117633
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9295,6 +9295,8 @@ with pkgs;
>  
>    memtester = callPackage ../tools/system/memtester { };
>  
> +  meraki = python3Packages.callPackage ../development/python-modules/meraki { };

There is a separate package that provides a CLI that I'm working on packaging. It needs this library to be packaged first though.
