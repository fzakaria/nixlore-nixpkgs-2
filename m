From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.luddite: init at 1.0.2
Date: Mon, 26 Jul 2021 14:48:57 +0000
Message-ID: <131182.rc676676555@nixpkgs.nixlore.dev>
In-Reply-To: <131182.patch.7038d52057ff@nixpkgs.nixlore.dev>
References: <131182@nixpkgs.nixlore.dev> <131182.patch.7038d52057ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131182#discussion_r676676555
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4229,6 +4229,8 @@ in {
>  
>    lsassy = callPackage ../development/python-modules/lsassy { };
>  
> +  luddite = callPackage ../development/python-modules/luddite { };

Can this be used as a library? If not we don't need this entry.
