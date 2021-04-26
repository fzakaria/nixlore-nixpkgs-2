From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin_10_5: remove unmaintained version
Date: Mon, 26 Apr 2021 00:56:53 +0000
Message-ID: <120520.rc619912067@nixpkgs.nixlore.dev>
In-Reply-To: <120520.patch.2ad8aa72ae32@nixpkgs.nixlore.dev>
References: <120520@nixpkgs.nixlore.dev> <120520.patch.2ad8aa72ae32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120520#discussion_r619912067
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2689,8 +2689,6 @@ in
>  
>    jellyfin = callPackage ../servers/jellyfin { };
>  
> -  jellyfin_10_5 = callPackage ../servers/jellyfin/10.5.x.nix { };

Please add an alias to aliases.nix.
