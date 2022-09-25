From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pomodoro: init at 0.1.0
Date: Sun, 25 Sep 2022 20:40:40 +0000
Message-ID: <182212.rc979457875@nixpkgs.nixlore.dev>
In-Reply-To: <182212.patch.3a8f682cd1cf@nixpkgs.nixlore.dev>
References: <182212@nixpkgs.nixlore.dev> <182212.patch.3a8f682cd1cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182212#discussion_r979457875
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29663,6 +29663,8 @@ with pkgs;
>  
>    polymake = callPackage ../applications/science/math/polymake { };
>  
> +  pomodoro = callPackage ../applications/misc/pomodoro { };

```suggestion
  pomodoro = callPackage ../applications/misc/pomodoro {
    inherit (darwin.apple_sdk.frameworks) Foundation;
  };
```
