From: "evilmav" <evilmav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qucs-s: 0.0.22 -> 1.0.2
Date: Thu, 04 May 2023 21:39:25 +0000
Message-ID: <223378.rc1185543652@nixpkgs.nixlore.dev>
In-Reply-To: <223378.rc1161180461@nixpkgs.nixlore.dev>
References: <223378@nixpkgs.nixlore.dev> <223378.rc1161180461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223378#discussion_r1185543652
X-GitHub-Login: evilmav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/qucs-s/default.nix b/pkgs/applications/science/electronics/qucs-s/default.nix
> @@ -1,27 +1,43 @@
> [...]
> -    sha256 = "0rrq2ddridc09m6fixdmbngn42xmv8cmdf6r8zzn2s98fqib5qd6";
> +    sha256 = "sha256-IdIq/ZY8y/OJ2E51DwhJvcgT+cMAMLozgSuxn8As6ZY=";
>    };
>  
> -  nativeBuildInputs = [ wrapGAppsHook cmake ];
> -  buildInputs = [ flex bison qt4 libX11 gperf adms ] ++ kernels;
> +  nativeBuildInputs = [ wrapQtAppsHook cmake ];
> +  buildInputs = [ flex bison qtbase qttools qtsvg qtwayland libX11 gperf adms ] ++ kernels;

Thank you for the hint! I've changed it [the next commit](https://github.com/NixOS/nixpkgs/pull/223378/commits/1ad5d99ecf15e6825579a904f7c92a0ddc39d174) while bumping to 1.0.2.
