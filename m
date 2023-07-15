From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zigHook: init
Date: Sat, 15 Jul 2023 03:20:15 +0000
Message-ID: <242397.rc1264305001@nixpkgs.nixlore.dev>
In-Reply-To: <242397.rc1261240368@nixpkgs.nixlore.dev>
References: <242397@nixpkgs.nixlore.dev> <242397.rc1261240368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242397#discussion_r1264305001
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/0.10.nix b/pkgs/development/compilers/zig/0.10.nix
> @@ -81,6 +81,10 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postInstallCheck
>    '';
>  
> +  setupHooks = [

You say,  like `wafHook`?

P.S.: nice idea!
