From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmi: init at 0.30.0
Date: Fri, 23 Jun 2023 18:03:05 +0000
Message-ID: <239420.rc1240133530@nixpkgs.nixlore.dev>
In-Reply-To: <239420.patch.2158b8eda14a@nixpkgs.nixlore.dev>
References: <239420@nixpkgs.nixlore.dev> <239420.patch.2158b8eda14a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239420#discussion_r1240133530
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13723,6 +13723,8 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Foundation;
>    };
>  
> +  wasmi = callPackage ../tools/misc/wasmi { };

Typo (fixes eval)

```suggestion
  wasmi = callPackage ../development/tools/wasmi { };
```
