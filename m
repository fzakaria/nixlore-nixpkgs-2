From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcab: init at 1.0b12
Date: Thu, 19 Oct 2023 20:54:42 +0000
Message-ID: <250536.rc1366100118@nixpkgs.nixlore.dev>
In-Reply-To: <250536.r1688632708@nixpkgs.nixlore.dev>
References: <250536@nixpkgs.nixlore.dev> <250536.r1688632708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250536#discussion_r1366100118
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9741,6 +9741,8 @@ with pkgs;
>  
>    last-resort = callPackage ../data/fonts/last-resort { };
>  
> +  lcab = callPackage ../tools/archivers/lcab { };

Can you put this in the new by-name hierarchy?
