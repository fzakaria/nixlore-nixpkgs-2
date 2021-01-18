From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] [REVIEW] codefresh: init at 0.74.8
Date: Mon, 18 Jan 2021 00:12:57 +0000
Message-ID: <105183.rc559261449@nixpkgs.nixlore.dev>
In-Reply-To: <105183.r570111381@nixpkgs.nixlore.dev>
References: <105183@nixpkgs.nixlore.dev> <105183.r570111381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105183#discussion_r559261449
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
> @@ -516,7 +516,7 @@ let
>      stdenv.mkDerivation {
>        name = "node-shell-${name}-${version}";
>  
> -      buildInputs = [ python nodejs ] ++ stdenv.lib.optional (stdenv.isLinux) util-linux ++ buildInputs;
> +      buildInputs = [ python nodejs ] ++ stdenv.lib.optional (stdenv.isLinux) utillinux ++ buildInputs;

Please revert this.
