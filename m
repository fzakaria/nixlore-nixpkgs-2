From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] z3: add 4.11
Date: Mon, 29 Aug 2022 18:49:50 +0000
Message-ID: <188650.rc957688147@nixpkgs.nixlore.dev>
In-Reply-To: <188650.rc956783516@nixpkgs.nixlore.dev>
References: <188650@nixpkgs.nixlore.dev> <188650.rc956783516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188650#discussion_r957688147
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34634,9 +34634,10 @@ with pkgs;
>  
>  
>    inherit (callPackages ../applications/science/logic/z3 { python = python2; })
> +    z3_4_11
>      z3_4_8
>      z3_4_7;

`aliases.nix` is largely used to "alias" removed packages with `throw` statements providing guidance.
