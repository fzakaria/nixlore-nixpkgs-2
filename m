From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] config.strictDepsByDefault: init option
Date: Wed, 27 Apr 2022 20:03:49 +0000
Message-ID: <170638.rc860199748@nixpkgs.nixlore.dev>
In-Reply-To: <170638.rc859967641@nixpkgs.nixlore.dev>
References: <170638@nixpkgs.nixlore.dev> <170638.rc859967641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170638#discussion_r860199748
X-GitHub-Login: Artturin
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

these aren't rendered anywhere.

strictDeps isn't documented properly anywhere and it shouldn't be documented here but in the stdenv chapter in the manual
