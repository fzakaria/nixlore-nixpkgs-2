From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferium: init at 4.1.1
Date: Fri, 20 May 2022 13:14:38 +0000
Message-ID: <173201.rc878131680@nixpkgs.nixlore.dev>
In-Reply-To: <173201.patch.fe74b42010c3@nixpkgs.nixlore.dev>
References: <173201@nixpkgs.nixlore.dev> <173201.patch.fe74b42010c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173201#discussion_r878131680
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31678,6 +31678,8 @@ with pkgs;
>  
>    fairymax = callPackage ../games/fairymax { };
>  
> +  ferium = callPackage ../games/ferium { };

```suggestion
  ferium = callPackage ../games/ferium {
  	inherit (darwin.apple_sdk.frameworks) Security;
  };
```
