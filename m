From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyspread: Correct dependencies and make wrapper
Date: Thu, 20 Aug 2020 13:06:12 +0000
Message-ID: <94537.rc473954011@nixpkgs.nixlore.dev>
In-Reply-To: <94537.rc472356364@nixpkgs.nixlore.dev>
References: <94537@nixpkgs.nixlore.dev> <94537.rc472356364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94537#discussion_r473954011
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22235,6 +22235,9 @@ in
>  
>    pybitmessage = callPackage ../applications/networking/instant-messengers/pybitmessage { };
>  
> +  wrapPyspread = libsForQt5.callPackage ../applications/misc/pyspread-app/wrap-pyspread.nix { };

When writing a NixOS module or a home-manager, should I call the file `wrap-pyspread.nix` directly?
