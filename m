From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trebleshot: remove
Date: Sun, 26 Sep 2021 20:30:17 +0000
Message-ID: <139391.rc716257235@nixpkgs.nixlore.dev>
In-Reply-To: <139391.rc716079615@nixpkgs.nixlore.dev>
References: <139391@nixpkgs.nixlore.dev> <139391.rc716079615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139391#discussion_r716257235
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9782,8 +9782,6 @@ with pkgs;
>  
>    trash-cli = callPackage ../tools/misc/trash-cli { };
>  
> -  trebleshot = libsForQt5.callPackage ../applications/networking/trebleshot { };

Done; did I do it right?
