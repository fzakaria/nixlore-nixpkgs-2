From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbw: 1.4.3 -> 1.5.0
Date: Wed, 01 Mar 2023 07:27:31 +0000
Message-ID: <217161.rc1121266234@nixpkgs.nixlore.dev>
In-Reply-To: <217161.patch.16f68c3db5e4@nixpkgs.nixlore.dev>
References: <217161@nixpkgs.nixlore.dev> <217161.patch.16f68c3db5e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217161#discussion_r1121266234
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rbw/default.nix b/pkgs/tools/security/rbw/default.nix
> @@ -26,61 +26,47 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "rbw";
> -  version = "1.4.3";
> +  version = "1.5.0";
>  
>    src = fetchCrate {

Why don't we use `fetchgit`?
