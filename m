From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: add hyperv driver
Date: Wed, 12 Aug 2020 16:32:48 +0000
Message-ID: <94599.rc469390341@nixpkgs.nixlore.dev>
In-Reply-To: <94599.patch.f8b88de23be3@nixpkgs.nixlore.dev>
References: <94599@nixpkgs.nixlore.dev> <94599.patch.f8b88de23be3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94599#discussion_r469390341
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
> @@ -8,6 +8,7 @@
>  , enableXen ? false, xen ? null
>  , enableIscsi ? false, openiscsi
>  , enableCeph ? false, ceph
> +, enableHyperv ? true, openwsman

It seems wrong that HyperV is enabled by default when the rest of the drivers are not. Personally, I'd rather have the default be they are all enabled and then if someone needs a smaller size, they would disable them. However, I don't know much about this package.

cc @volth @fpletz
