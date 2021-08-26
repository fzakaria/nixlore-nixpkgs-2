From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-analyzer: enable check by default
Date: Thu, 26 Aug 2021 01:57:09 +0000
Message-ID: <135610.rc696230173@nixpkgs.nixlore.dev>
In-Reply-To: <135610.rc695752961@nixpkgs.nixlore.dev>
References: <135610@nixpkgs.nixlore.dev> <135610.rc695752961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135610#discussion_r696230173
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rust-analyzer/default.nix b/pkgs/development/tools/rust/rust-analyzer/default.nix
> @@ -17,9 +16,14 @@ rustPlatform.buildRustPackage rec {
>      sha256 = "sha256-6Tbgy77Essi3Hyd5kdJ7JJbx7RuFZQWURfRrpScvPPQ=";
>    };
>  
> +  patches = [

Thank you!
