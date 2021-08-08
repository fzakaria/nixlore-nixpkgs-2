From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdesktop: fix qt5 selection, cleanup
Date: Sun, 08 Aug 2021 17:15:50 +0000
Message-ID: <132860.rc684804170@nixpkgs.nixlore.dev>
In-Reply-To: <132860.rc684157377@nixpkgs.nixlore.dev>
References: <132860@nixpkgs.nixlore.dev> <132860.rc684157377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132860#discussion_r684804170
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27543,7 +27543,7 @@ in
>  
>    taskopen = callPackage ../applications/misc/taskopen { };
>  
> -  tdesktop = qt5.callPackage ../applications/networking/instant-messengers/telegram/tdesktop {
> +  tdesktop = libsForQt5.callPackage ../applications/networking/instant-messengers/telegram/tdesktop {
>      inherit (xorg) libpthreadstubs libXdmcp;

> For example, to use modern tdesktop on ancient NixOS

We only support 21.05 and not ancient versions :)
