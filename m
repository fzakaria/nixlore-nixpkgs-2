From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: add hyperv driver
Date: Tue, 29 Dec 2020 02:08:33 +0000
Message-ID: <94599.rc549542631@nixpkgs.nixlore.dev>
In-Reply-To: <94599.rc469390341@nixpkgs.nixlore.dev>
References: <94599@nixpkgs.nixlore.dev> <94599.rc469390341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94599#discussion_r549542631
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
> @@ -8,6 +8,7 @@
>  , enableXen ? false, xen ? null
>  , enableIscsi ? false, openiscsi
>  , enableCeph ? false, ceph
> +, enableHyperv ? true, openwsman

Please disable this by default because this will be used by a very tiny amount of people.
