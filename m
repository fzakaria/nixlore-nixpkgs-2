From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gen-license: init at 0.1.2
Date: Fri, 21 Jul 2023 02:30:49 +0000
Message-ID: <244600.rc1270168597@nixpkgs.nixlore.dev>
In-Reply-To: <244600.patch.6068a73e5f10@nixpkgs.nixlore.dev>
References: <244600@nixpkgs.nixlore.dev> <244600.patch.6068a73e5f10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244600#discussion_r1270168597
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1671,6 +1671,8 @@ with pkgs;
>  
>    gen6dns = callPackage ../tools/networking/gen6dns { };
>  
> +  gen-license = callPackage ../development/tools/gen-license { };
> +

```suggestion
  gen-license = callPackage ../development/tools/gen-license {
    inherit (darwin.apple_sdk.frameworks) Security;
  };
```
