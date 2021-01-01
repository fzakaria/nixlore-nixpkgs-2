From: "ndarwincorn" <ndarwincorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.cdk8s-cli: init at 1.0.0-beta.5
Date: Fri, 01 Jan 2021 19:00:35 +0000
Message-ID: <100540.rc550796056@nixpkgs.nixlore.dev>
In-Reply-To: <100540.rc545729357@nixpkgs.nixlore.dev>
References: <100540@nixpkgs.nixlore.dev> <100540.rc545729357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100540#discussion_r550796056
X-GitHub-Login: ndarwincorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/composition.nix b/pkgs/development/node-packages/composition.nix
> @@ -6,12 +6,12 @@
>  
>  let
>    nodeEnv = import ./node-env.nix {
> -    inherit (pkgs) stdenv python2 util-linux runCommand writeTextFile;
> +    inherit (pkgs) stdenv python2 utillinux runCommand writeTextFile;

no worries, node2nix automatically made that change when I ran generate.sh and I was curious whether I should've included it
