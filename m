From: "skykanin" <skykanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-unwrapped: add darwin
Date: Thu, 04 Apr 2024 20:09:59 +0000
Message-ID: <236936.rc1552364637@nixpkgs.nixlore.dev>
In-Reply-To: <236936.patch.5035e90ffa0d@nixpkgs.nixlore.dev>
References: <236936@nixpkgs.nixlore.dev> <236936.patch.5035e90ffa0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236936#discussion_r1552364637
X-GitHub-Login: skykanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/librewolf/update.nix b/pkgs/applications/networking/browsers/librewolf/update.nix
> @@ -44,6 +45,13 @@ writeScript "update-librewolf" ''
>      exit 1
>    fi
>  
> +  macosAssets=$(curl https://gitlab.com/api/v4/projects/librewolf-community%2Fbrowser%2Fmacos/releases/v$latestTag/assets/links)

As previously mentioned `librewolf-community` is archived, use `https://gitlab.com/librewolf-community/browser/bsys6/-/archive/$latestTag-1/bsys6-$latestTag-1.tar.gz` instead
