From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: fixed building with cliSupport = false
Date: Tue, 23 Feb 2021 22:52:20 +0000
Message-ID: <114173.c784570432@nixpkgs.nixlore.dev>
In-Reply-To: <114173@nixpkgs.nixlore.dev>
References: <114173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114173#issuecomment-784570432
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> { pkgs ? import <nixpkgs> {} }:
> 
> let
>   nocliphp = pkgs.php.override {
>     cliSupport = false;
>   };
> in nocliphp
> ```
Or more easily: ``nix-build -E "with import ./. {}; php.override { cliSupport = false; }"``
