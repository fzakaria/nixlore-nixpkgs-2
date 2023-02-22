From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xborders: init at 3.4
Date: Wed, 22 Feb 2023 01:46:13 +0000
Message-ID: <217402.rc1113741650@nixpkgs.nixlore.dev>
In-Reply-To: <217402.rc1113733957@nixpkgs.nixlore.dev>
References: <217402@nixpkgs.nixlore.dev> <217402.rc1113733957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217402#discussion_r1113741650
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33956,6 +33956,8 @@ with pkgs;
>      gtk = gtk2;
>    };
>  
> +  xborders = callPackage ../applications/window-managers/xborders { };

Alright. I noticed some things that were window manager-tangential such as picom were in `applications/window-managers`, so I thought it'd be appropriate to put it there since it's related. I'll move it.
