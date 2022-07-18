From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcptt: init at 2.5.3
Date: Mon, 18 Jul 2022 12:01:01 +0000
Message-ID: <181863.rc923293498@nixpkgs.nixlore.dev>
In-Reply-To: <181863.patch.21ea512d8862@nixpkgs.nixlore.dev>
References: <181863@nixpkgs.nixlore.dev> <181863.patch.21ea512d8862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181863#discussion_r923293498
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10034,6 +10034,8 @@ with pkgs;
>  
>    rcon = callPackage ../tools/networking/rcon { };
>  
> +  rcptt = callPackage ../applications/editors/rcptt { };

If I'm understanding the description of this package correctly, it is not an actual "editor" like, for instance, Vim or Emacs. We probably should move that to some other category then.
