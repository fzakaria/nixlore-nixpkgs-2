From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighthouse: init at 3.1.2
Date: Wed, 21 Sep 2022 13:58:32 +0000
Message-ID: <189023.rc976547057@nixpkgs.nixlore.dev>
In-Reply-To: <189023.patch.59e3addfebc7@nixpkgs.nixlore.dev>
References: <189023@nixpkgs.nixlore.dev> <189023.patch.59e3addfebc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189023#discussion_r976547057
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35864,6 +35864,8 @@ with pkgs;
>  
>    lguf-brightness = callPackage ../misc/lguf-brightness { };
>  
> +  lighthouse = callPackage ../applications/blockchains/lighthouse { };

```suggestion
  lighthouse = callPackage ../applications/blockchains/lighthouse {
    inherit (darwin.apple_sdk.frameworks) Security;
  };
```
