From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: add latestCompatibleLinuxPackages option
Date: Wed, 04 Aug 2021 19:20:18 +0000
Message-ID: <126980.rc682894079@nixpkgs.nixlore.dev>
In-Reply-To: <126980.patch.fd7dcd2cf4ad@nixpkgs.nixlore.dev>
References: <126980@nixpkgs.nixlore.dev> <126980.patch.fd7dcd2cf4ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126980#discussion_r682894079
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
> @@ -155,3 +155,5 @@ pt-services.clipcat.enable).
>  - The wordpress module provides a new interface which allows to use different webservers with the new option [`services.wordpress.webserver`](options.html#opt-services.wordpress.webserver).  Currently `httpd` and `nginx` are supported. The definitions of wordpress sites should now be set in [`services.wordpress.sites`](options.html#opt-services.wordpress.sites).
>  
>    Sites definitions that use the old interface are automatically migrated in the new option. This backward compatibility will be removed in 22.05.
> +
> +- Zfs: `latestCompatibleLinuxPackges` is now exported on the zfs package. One can use `boot.kernelPackages = config.boot.zfs.package.latestCompatibleLinuxPackges;` to always track the latest compatible kernel with a given version of zfs.

`latestCompatibleLinuxPackages`
