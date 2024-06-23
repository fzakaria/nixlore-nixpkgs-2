From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] NixOS Module: Emptty Display Manager
Date: Sun, 23 Jun 2024 13:01:03 +0000
Message-ID: <224378.rc1650070867@nixpkgs.nixlore.dev>
In-Reply-To: <224378.patch.3fbdd8933f74@nixpkgs.nixlore.dev>
References: <224378@nixpkgs.nixlore.dev> <224378.patch.3fbdd8933f74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224378#discussion_r1650070867
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30253,7 +30253,9 @@ with pkgs;
>    # If you turn this into "real" alias again, please add it to pkgs/top-level/packages-config.nix again too
>    emacsPackages = emacs.pkgs;
>  
> -  emptty = callPackage ../applications/display-managers/emptty { };
> +  emptty-unwrapped = callPackage ../applications/display-managers/emptty { };

Move this to `pkgs/by-name`
