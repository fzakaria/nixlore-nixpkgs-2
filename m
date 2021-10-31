From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marble-marcher: init at unstable-2019-04-22
Date: Sun, 31 Oct 2021 22:44:59 +0000
Message-ID: <144037.rc739886935@nixpkgs.nixlore.dev>
In-Reply-To: <144037.patch.a1d9b04db170@nixpkgs.nixlore.dev>
References: <144037@nixpkgs.nixlore.dev> <144037.patch.a1d9b04db170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144037#discussion_r739886935
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21005,6 +21005,8 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) CoreServices;
>    };
>  
> +  MarbleMarcher = callPackage ../games/MarbleMarcher {};

```suggestion
  marble-marcher = callPackage ../games/marble-marcher {};
```
