From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jabcode: init at git-2020-05-13
Date: Mon, 13 Jul 2020 20:53:55 +0000
Message-ID: <92697.rc453926327@nixpkgs.nixlore.dev>
In-Reply-To: <92697.patch.18ce5dbba423@nixpkgs.nixlore.dev>
References: <92697@nixpkgs.nixlore.dev> <92697.patch.18ce5dbba423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92697#discussion_r453926327
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20520,6 +20520,16 @@ in
>  
>    j4-dmenu-desktop = callPackage ../applications/misc/j4-dmenu-desktop { };
>  
> +  jabcode = callPackage ../development/libraries/jabcode/default.nix { };

`default.nix` doesn't need to be specified (and usually isn't)
