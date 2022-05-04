From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firewalld: init at 1.1.1
Date: Wed, 04 May 2022 19:01:09 +0000
Message-ID: <170952.rc865171543@nixpkgs.nixlore.dev>
In-Reply-To: <170952.rc862346215@nixpkgs.nixlore.dev>
References: <170952@nixpkgs.nixlore.dev> <170952.rc862346215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170952#discussion_r865171543
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8530,8 +8532,6 @@ with pkgs;
>  
>    networkmanager-sstp = callPackage ../tools/networking/networkmanager/sstp { };
>  
> -  networkmanagerapplet = callPackage ../tools/networking/networkmanager/applet { };

If anything, we should have renamed the VPN plug-ins to use `NetworkManager` prefix (or `network-manager` if we want to avoid the caps). But really network-manager-applet is a separate project for controlling NetworkManager so how NetworkManager plug-ins are named should have no bearing on it.
