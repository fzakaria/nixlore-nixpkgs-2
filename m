From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ardour: 7.5 -> 8.0
Date: Thu, 12 Oct 2023 22:04:59 +0000
Message-ID: <259979.rc1357489741@nixpkgs.nixlore.dev>
In-Reply-To: <259979.patch.c2ed6c18430e@nixpkgs.nixlore.dev>
References: <259979@nixpkgs.nixlore.dev> <259979.patch.c2ed6c18430e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259979#discussion_r1357489741
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30621,7 +30621,6 @@ with pkgs;
>      texlive = texlive.combined.scheme-medium;
>    };
>  
> -  ardour_6 = callPackage ../applications/audio/ardour/6.nix { };

The deletion notice must be added to `aliases.nix`.
