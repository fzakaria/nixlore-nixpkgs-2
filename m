From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable Xen everywhere it can be
Date: Fri, 02 Apr 2021 08:48:46 +0000
Message-ID: <118272.rc606142413@nixpkgs.nixlore.dev>
In-Reply-To: <118272.patch.a5aa93628ca8@nixpkgs.nixlore.dev>
References: <118272@nixpkgs.nixlore.dev> <118272.patch.a5aa93628ca8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118272#discussion_r606142413
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -385,6 +385,11 @@ mapAliases ({
>    linuxPackages_testing_hardened = throw "linuxPackages_testing_hardened has been removed, please use linuxPackages_latest_hardened";
>    linux_testing_hardened = throw "linux_testing_hardened has been removed, please use linux_latest_hardened";
>  
> +  linuxPackages_xen_dom0 = linuxPackages;
> +  linuxPackages_latest_xen_dom0 = linuxPackages_latest;
> +  linuxPackages_xen_dom0_hardened = linuxPackages_hardened;
> +  linuxPackages_latest_xen_dom0_hardened = linuxPackages_latest_hardened;

Add comments stating when these were added.
