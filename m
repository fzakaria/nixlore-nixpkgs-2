From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Thu, 08 Dec 2022 18:35:15 +0000
Message-ID: <175649.rc1043695585@nixpkgs.nixlore.dev>
In-Reply-To: <175649.patch.8ad0103a349b@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev> <175649.patch.8ad0103a349b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#discussion_r1043695585
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -47,6 +47,10 @@ let
>        feature = "set `strictDeps` to true by default";
>      };
>  
> +    structuredAttrsByDefault = mkMassRebuild {
> +      feature = "set `__structuredAttrs` to true by default";

(fyi) Can't link anything yet :(

 - https://github.com/NixOS/nix/issues/7429
