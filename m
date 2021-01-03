From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solanum: use older autoreconfHook & support parallel building
Date: Sun, 03 Jan 2021 17:04:16 +0000
Message-ID: <108330.rc551030177@nixpkgs.nixlore.dev>
In-Reply-To: <108330.patch.7dfb3fb5f6d4@nixpkgs.nixlore.dev>
References: <108330@nixpkgs.nixlore.dev> <108330.patch.7dfb3fb5f6d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108330#discussion_r551030177
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7562,7 +7562,9 @@ in
>  
>    solaar = callPackage ../applications/misc/solaar {};
>  
> -  solanum = callPackage ../servers/irc/solanum {};
> +  solanum = callPackage ../servers/irc/solanum {
> +    autoreconfHook = autoreconfHook269;

buildPackages.autoreconfHook269 for cross
