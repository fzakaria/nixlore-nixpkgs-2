From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] listen1: init at 2.31.0
Date: Thu, 21 Dec 2023 23:43:38 +0000
Message-ID: <259496.rc1434594315@nixpkgs.nixlore.dev>
In-Reply-To: <259496@nixpkgs.nixlore.dev>
References: <259496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259496#discussion_r1434594315
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33454,6 +33454,8 @@ with pkgs;
>  
>    linuxsampler = callPackage ../applications/audio/linuxsampler { };
>  
> +  listen1 = callPackage ../applications/audio/listen1 { };

Please use the `pkgs/by-name` hierarchy, read `pkgs/by-name/README.md` for instructions.
