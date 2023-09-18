From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: add version tests
Date: Mon, 18 Sep 2023 17:16:38 +0000
Message-ID: <255781.rc1329055504@nixpkgs.nixlore.dev>
In-Reply-To: <255781.patch.5d1d568ce60d@nixpkgs.nixlore.dev>
References: <255781@nixpkgs.nixlore.dev> <255781.patch.5d1d568ce60d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255781#discussion_r1329055504
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/skhd/default.nix b/pkgs/os-specific/darwin/skhd/default.nix
> @@ -31,6 +33,11 @@ stdenv.mkDerivation (finalAttrs: {
>      substituteInPlace $out/Library/LaunchDaemons/org.nixos.skhd.plist --subst-var out
>    '';
>  
> +  passthru.tests.version = testers.testVersion {
> +    package = skhd;

finalAttrs available
