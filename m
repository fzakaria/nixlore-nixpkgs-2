From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lief: build from source and enable python bindings
Date: Wed, 21 Apr 2021 00:40:03 +0000
Message-ID: <119997.rc617124721@nixpkgs.nixlore.dev>
In-Reply-To: <119997.patch.fd21963e8b89@nixpkgs.nixlore.dev>
References: <119997@nixpkgs.nixlore.dev> <119997.patch.fd21963e8b89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119997#discussion_r617124721
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3996,6 +3996,10 @@ in {
>  
>    license-expression = callPackage ../development/python-modules/license-expression { };
>  
> +  lief = (toPythonModule (pkgs.lief.override {
> +    python3 = python;

```suggestion
    inherit python;
```
