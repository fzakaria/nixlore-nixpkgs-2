From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zigHook: init
Date: Wed, 12 Jul 2023 14:09:43 +0000
Message-ID: <242397.rc1261240368@nixpkgs.nixlore.dev>
In-Reply-To: <242397@nixpkgs.nixlore.dev>
References: <242397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242397#discussion_r1261240368
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/0.10.nix b/pkgs/development/compilers/zig/0.10.nix
> @@ -81,6 +81,10 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postInstallCheck
>    '';
>  
> +  setupHooks = [

something I'm not sure about is whether the hooks should live in the zig derivation or their own separate derivations
