From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openconnect_pa: remove, integrated in openconnect upstream
Date: Tue, 18 May 2021 01:04:16 +0000
Message-ID: <123123.rc633960412@nixpkgs.nixlore.dev>
In-Reply-To: <123123.patch.908017d33b26@nixpkgs.nixlore.dev>
References: <123123@nixpkgs.nixlore.dev> <123123.patch.908017d33b26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123123#discussion_r633960412
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9341,10 +9341,6 @@ in
>      SDL = SDL_sixel;
>    };
>  
> -  openconnect_pa = callPackage ../tools/networking/openconnect_pa {

Please add an alias with a throw into aliases.nix.
