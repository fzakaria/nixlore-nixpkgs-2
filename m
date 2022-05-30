From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] automoc4: remove
Date: Mon, 30 May 2022 09:44:37 +0000
Message-ID: <175214.rc884637147@nixpkgs.nixlore.dev>
In-Reply-To: <175214.rc884197193@nixpkgs.nixlore.dev>
References: <175214@nixpkgs.nixlore.dev> <175214.rc884197193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175214#discussion_r884637147
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14916,8 +14916,6 @@ with pkgs;
>  
>    automake116x = callPackage ../development/tools/misc/automake/automake-1.16.x.nix { };
>  
> -  automoc4 = callPackage ../development/tools/misc/automoc4 { };
> -

Aha. They'll get an exception either way. They'll know `automoc4` was removed, because what else should have happened to it?

The only thing adding an alias does is making `aliases.nix` longer.
