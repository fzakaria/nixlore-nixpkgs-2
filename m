From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sysz: init at 1.2.2
Date: Mon, 20 Sep 2021 19:18:05 +0000
Message-ID: <138507.rc712446783@nixpkgs.nixlore.dev>
In-Reply-To: <138507.patch.35b3dce8f593@nixpkgs.nixlore.dev>
References: <138507@nixpkgs.nixlore.dev> <138507.patch.35b3dce8f593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138507#discussion_r712446783
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32764,4 +32764,6 @@ with pkgs;
>    zthrottle = callPackage ../tools/misc/zthrottle { };
>  
>    zktree = callPackage ../applications/misc/zktree {};
> +
> +  sysz = callPackage  ../tools/misc/sysz { };

Please sort this into a fitting category and sort there alphabetically.
