From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kimg: init at 0.3.0
Date: Fri, 21 Aug 2020 16:09:24 +0000
Message-ID: <95890.rc474792531@nixpkgs.nixlore.dev>
In-Reply-To: <95890.rc474777442@nixpkgs.nixlore.dev>
References: <95890@nixpkgs.nixlore.dev> <95890.rc474777442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95890#discussion_r474792531
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4828,6 +4828,8 @@ in
>  
>    kippo = callPackage ../servers/kippo { };
>  
> +  kimg = callPackage ../development/tools/misc/kimg { };

> That would make sense. Should I make a new folder, `development/tools/knightos` as well?

I wouldn't do that, but you could rename the directory to `knightos-kimg`.

Edit: I guess another option would be to call the directory `knightos` and then name this derivation `kimg.nix` in that directory and the compiler `kcc.nix` in the same directory (which is probably what you meant). No strong preference :).
