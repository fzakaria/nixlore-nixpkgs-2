From: "radhus" <radhus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: add 4.15 version
Date: Sun, 14 Nov 2021 19:48:40 +0000
Message-ID: <121513.rc748899815@nixpkgs.nixlore.dev>
In-Reply-To: <121513.rc748881752@nixpkgs.nixlore.dev>
References: <121513@nixpkgs.nixlore.dev> <121513.rc748881752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121513#discussion_r748899815
X-GitHub-Login: radhus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/4.10.nix b/pkgs/applications/virtualization/xen/4.10.nix
> @@ -8,6 +8,9 @@
>  , withOVMF ? false, OVMF
>  , withLibHVM ? true
>  
> +# xen
> +, lvm2, ncurses, python2Packages

Xen 4.10 only supports Python 2. This line is moved from `generic.nix` to make that file python version agnostic.
