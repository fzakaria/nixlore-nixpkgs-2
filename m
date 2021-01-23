From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hindsight: init at 2021.01.16
Date: Sat, 23 Jan 2021 19:19:18 +0000
Message-ID: <110620.rc563188967@nixpkgs.nixlore.dev>
In-Reply-To: <110620.r574870087@nixpkgs.nixlore.dev>
References: <110620@nixpkgs.nixlore.dev> <110620.r574870087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110620#discussion_r563188967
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

Please revert all those changes. Also node2nix is currently broken and does not eval on master.
