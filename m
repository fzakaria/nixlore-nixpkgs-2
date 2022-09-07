From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyan: init at 1.2.4
Date: Wed, 07 Sep 2022 06:11:15 +0000
Message-ID: <190027.rc964419611@nixpkgs.nixlore.dev>
In-Reply-To: <190027.patch.5cf499310fbd@nixpkgs.nixlore.dev>
References: <190027@nixpkgs.nixlore.dev> <190027.patch.5cf499310fbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190027#discussion_r964419611
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26614,6 +26614,8 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Carbon;
>    };
>  
> +  cyan = callPackage ../applications/graphics/cyan {};

```suggestion
  cyan = libsForQt5.callPackage ../applications/graphics/cyan {};
```
If this is a native QT application maybe we should call it like this? We could remove the qt5 prefix above then.
