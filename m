From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssdfs-utils: init at 4.27
Date: Mon, 22 May 2023 16:28:30 +0000
Message-ID: <233413.rc1200751548@nixpkgs.nixlore.dev>
In-Reply-To: <233413.patch.67e075221c04@nixpkgs.nixlore.dev>
References: <233413@nixpkgs.nixlore.dev> <233413.patch.67e075221c04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233413#discussion_r1200751548
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4050,6 +4050,8 @@ with pkgs;
>  
>    btrfs-snap = callPackage ../tools/filesystems/btrfs-snap { };
>  
> +  ssdfs-utils = callPackage ../tools/filesystems/ssdfs-utils { };

Why not ssdfs-tools, like the repo (and also the alpine package)?
