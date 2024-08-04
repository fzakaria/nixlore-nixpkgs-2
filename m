From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gn: 2020-03-09 -> 2024-05-13
Date: Sun, 04 Aug 2024 16:01:06 +0000
Message-ID: <221306.rc1703275544@nixpkgs.nixlore.dev>
In-Reply-To: <221306.patch.e0b3df477bb5@nixpkgs.nixlore.dev>
References: <221306@nixpkgs.nixlore.dev> <221306.patch.e0b3df477bb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221306#discussion_r1703275544
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gn/default.nix b/pkgs/development/tools/build-managers/gn/default.nix
> @@ -1,10 +1,10 @@
> [...]
> -  revNum = "1718"; # git describe HEAD --match initial-commit | cut -d- -f3
> -  version = "2020-03-09";
> -  sha256 = "1asc14y8by7qcn10vbk467hvx93s30pif8r0brissl0sihsaqazr";
> +  # Note: Please use the recommended version for Chromium stabe, i.e. from
> +  # <nixpkgs>/pkgs/applications/networking/browsers/chromium/upstream-info.nix
> +  rev = "f99e015ac35f689cfdbf46e4eb174e5d2da78d8e";
> +  revNum = "2140"; # git describe $rev --match initial-commit | cut -d- -f3
> +  version = "2024-01-22";

Can you synchronize this again?
