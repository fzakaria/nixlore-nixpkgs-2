From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 16:21:30 +0000
Message-ID: <126993.rc652849073@nixpkgs.nixlore.dev>
In-Reply-To: <126993.patch.c9d456ad6050@nixpkgs.nixlore.dev>
References: <126993@nixpkgs.nixlore.dev> <126993.patch.c9d456ad6050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126993#discussion_r652849073
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/proglodyte-wasm/default.nix b/pkgs/development/interpreters/proglodyte-wasm/default.nix
> @@ -30,7 +30,8 @@ let
>  in
>  
>  stdenv.mkDerivation {
> -  name = "wasm-0.0.1";

We might as well drop this. The repo has 0 stars and is unmaintained since 5 years.
