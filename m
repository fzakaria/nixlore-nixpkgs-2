From: "Preisschild" <Preisschild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.plexapi: 3.6.0 -> 4.1.2
Date: Tue, 06 Oct 2020 17:28:59 +0000
Message-ID: <99699.rc500473260@nixpkgs.nixlore.dev>
In-Reply-To: <99699.rc500457825@nixpkgs.nixlore.dev>
References: <99699@nixpkgs.nixlore.dev> <99699.rc500457825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99699#discussion_r500473260
X-GitHub-Login: Preisschild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4498,7 +4498,7 @@ in {
>  
>    playsound = callPackage ../development/python-modules/playsound { };
>  
> -  plexapi = callPackage ../development/python-modules/plexapi { };
> +  plexapi = disabledIf isPy27 (callPackage ../development/python-modules/plexapi { });

Done. Thanks for the information :+1:
