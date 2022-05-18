From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yutto: init at 2.0.0b13
Date: Wed, 18 May 2022 02:10:43 +0000
Message-ID: <173134.rc875407855@nixpkgs.nixlore.dev>
In-Reply-To: <173134.rc875345179@nixpkgs.nixlore.dev>
References: <173134@nixpkgs.nixlore.dev> <173134.rc875345179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173134#discussion_r875407855
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30940,6 +30942,8 @@ with pkgs;
>  
>    ytmdl = callPackage ../tools/misc/ytmdl { };
>  
> +  yutto = callPackage ../tools/misc/yutto { };

I thought yutto is an application instead of a library. Should I put it into python-packages.nix?
