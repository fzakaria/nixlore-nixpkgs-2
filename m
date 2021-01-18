From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doxyrest: init at master
Date: Mon, 18 Jan 2021 13:14:45 +0000
Message-ID: <98449.rc559558473@nixpkgs.nixlore.dev>
In-Reply-To: <98449.patch.0aa18f3853ba@nixpkgs.nixlore.dev>
References: <98449@nixpkgs.nixlore.dev> <98449.patch.0aa18f3853ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98449#discussion_r559558473
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10957,6 +10957,8 @@ in
>      inherit (darwin.apple_sdk.frameworks) CoreServices;
>    };
>  
> +  doxyrest = callPackage ../development/tools/documentation/doxyrest {};

```suggestion
  doxyrest = callPackage ../development/tools/documentation/doxyrest { };
```
