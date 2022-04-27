From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] config.strictDepsByDefault: init option
Date: Wed, 27 Apr 2022 15:53:05 +0000
Message-ID: <170638.rc859967641@nixpkgs.nixlore.dev>
In-Reply-To: <170638.patch.33415135b0d1@nixpkgs.nixlore.dev>
References: <170638@nixpkgs.nixlore.dev> <170638.patch.33415135b0d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170638#discussion_r859967641
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -32,6 +32,10 @@ let
>        feature = "run <literal>checkPhase</literal> by default";
>      };
> 
> +    strictDepsByDefault = mkMassRebuild {
> +      feature = "set <literal>strictDeps</literal> to true by default";

Maybe give some context?
Not sure if this is actually rendered to docs somewhere :thinking:
