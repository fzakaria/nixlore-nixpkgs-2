From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.cdk8s-cli: init at 1.0.0-beta.5
Date: Fri, 18 Dec 2020 10:06:42 +0000
Message-ID: <100540.rc545729357@nixpkgs.nixlore.dev>
In-Reply-To: <100540@nixpkgs.nixlore.dev>
References: <100540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100540#discussion_r545729357
X-GitHub-Login: SuperSandro2000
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

Until we update node2nix you need to revert the utillinux changes. Sorry about that.
