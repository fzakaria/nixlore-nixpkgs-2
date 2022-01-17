From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.resolvelib: 0.5.5 -> 0.8.1
Date: Mon, 17 Jan 2022 20:06:00 +0000
Message-ID: <155380.rc786267553@nixpkgs.nixlore.dev>
In-Reply-To: <155380.rc786255738@nixpkgs.nixlore.dev>
References: <155380@nixpkgs.nixlore.dev> <155380.rc786255738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155380#discussion_r786267553
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8493,7 +8493,18 @@ in {
>  
>    resampy = callPackage ../development/python-modules/resampy { };
>  
> -  resolvelib = callPackage ../development/python-modules/resolvelib { };
> +  resolvelib-0_5 = callPackage ../development/python-modules/resolvelib {

Right , but there's only Ansible and pdm (once the PR lands) that use it and they are both applications. 

Alternatively we'd have to mark Ansible broken or fix it upstream to land pdm.

I can move the Ansible version into the Ansible package if that would help.
