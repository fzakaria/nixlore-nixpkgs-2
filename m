From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: add version tests
Date: Mon, 18 Sep 2023 17:16:53 +0000
Message-ID: <255781.rc1329055750@nixpkgs.nixlore.dev>
In-Reply-To: <255781.patch.ce5238de4a94@nixpkgs.nixlore.dev>
References: <255781@nixpkgs.nixlore.dev> <255781.patch.ce5238de4a94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255781#discussion_r1329055750
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ncdu/default.nix b/pkgs/tools/misc/ncdu/default.nix
> @@ -31,6 +33,11 @@ stdenv.mkDerivation (finalAttrs: {
>      installManPage ncdu.1
>    '';
>  
> +  passthru.tests.version = testers.testVersion {
> +    package = ncdu;

finalAttrs available
