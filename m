From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] doc: dedocbookify nixpkgs manual
Date: Sat, 01 Jul 2023 14:29:49 +0000
Message-ID: <239636.rc1248861232@nixpkgs.nixlore.dev>
In-Reply-To: <239636.rc1248859616@nixpkgs.nixlore.dev>
References: <239636@nixpkgs.nixlore.dev> <239636.rc1248859616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239636#discussion_r1248861232
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixdoc/default.nix b/pkgs/tools/nix/nixdoc/default.nix
> @@ -2,38 +2,24 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "nixdoc";
> -  version = "1.0.1";
> +  version = "2.2.0-git+61f63fab";

hopefully we can get a release tagged on nixdoc for just this and use plain `2.2.0` instead.
