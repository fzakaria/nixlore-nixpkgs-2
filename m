From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.gateway: init at 213.5744.213
Date: Sat, 25 Jun 2022 18:45:29 +0000
Message-ID: <148035.rc906712971@nixpkgs.nixlore.dev>
In-Reply-To: <148035.patch.0333fd791901@nixpkgs.nixlore.dev>
References: <148035@nixpkgs.nixlore.dev> <148035.patch.0333fd791901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148035#discussion_r906712971
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
> @@ -69,6 +69,24 @@ let
>        };
>      });
>  
> +  buildGateway = { name, version, src, license, description, wmClass, ... }:
> +    (mkJetBrainsProduct {
> +      inherit name version src wmClass jdk;

is name latter converted to pname? If not that should be fixed in another PR
