From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-azure-login: init at 3.3.0
Date: Wed, 27 Jan 2021 23:45:43 +0000
Message-ID: <110634.rc565719396@nixpkgs.nixlore.dev>
In-Reply-To: <110634.rc563205514@nixpkgs.nixlore.dev>
References: <110634@nixpkgs.nixlore.dev> <110634.rc563205514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110634#discussion_r565719396
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/composition.nix b/pkgs/development/node-packages/composition.nix
> @@ -6,7 +6,7 @@
>  
>  let
>    nodeEnv = import ./node-env.nix {
> -    inherit (pkgs) stdenv python2 util-linux runCommand writeTextFile;
> +    inherit (pkgs) stdenv python2 utillinux runCommand writeTextFile;

This change breaks eval. If you update to the latest master you should get node2nix 1.9.0 which fixes this.
