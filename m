From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_2-dev: init at dev.go2go branch
Date: Thu, 24 Dec 2020 22:02:15 +0000
Message-ID: <107538.rc548754519@nixpkgs.nixlore.dev>
In-Reply-To: <107538.patch.fd6f76bf9bb2@nixpkgs.nixlore.dev>
References: <107538@nixpkgs.nixlore.dev> <107538.patch.fd6f76bf9bb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107538#discussion_r548754519
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9525,6 +9525,13 @@ in
>      buildPackages = buildPackages // { stdenv = gcc8Stdenv; };
>    });
>  
> +  go_2-dev = callPackage ../development/compilers/go/2-dev.nix ({
> +    inherit (darwin.apple_sdk.frameworks) Security Foundation;

```suggestion
    inherit (darwin.apple_sdk.frameworks) Foundation Security;
```
