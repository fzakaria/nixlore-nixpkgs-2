From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onagre: fix add dependencies and wrap binary
Date: Sat, 28 Oct 2023 10:20:21 +0000
Message-ID: <235072.rc1375229342@nixpkgs.nixlore.dev>
In-Reply-To: <235072.rc1374327484@nixpkgs.nixlore.dev>
References: <235072@nixpkgs.nixlore.dev> <235072.rc1374327484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235072#discussion_r1375229342
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/onagre/default.nix b/pkgs/applications/misc/onagre/default.nix
> @@ -27,14 +35,35 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoSha256 = "sha256-IOhAGrAiT2mnScNP7k7XK9CETUr6BjGdQVdEUvTYQT4=";

Maybe, what would the difference here be?
