From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firewalld: init at 1.1.1
Date: Wed, 04 May 2022 20:44:34 +0000
Message-ID: <170952.rc865360553@nixpkgs.nixlore.dev>
In-Reply-To: <170952.rc862346215@nixpkgs.nixlore.dev>
References: <170952@nixpkgs.nixlore.dev> <170952.rc862346215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170952#discussion_r865360553
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8530,8 +8532,6 @@ with pkgs;
>  
>    networkmanager-sstp = callPackage ../tools/networking/networkmanager/sstp { };
>  
> -  networkmanagerapplet = callPackage ../tools/networking/networkmanager/applet { };

Feel free to rename it again but without any dashes or capital letters you can't read it.
