From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appcsxcad: init at unstable-2020-01-04
Date: Tue, 11 Aug 2020 05:40:22 +0000
Message-ID: <95138.rc468337783@nixpkgs.nixlore.dev>
In-Reply-To: <95138.patch.22c682e95307@nixpkgs.nixlore.dev>
References: <95138@nixpkgs.nixlore.dev> <95138.patch.22c682e95307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95138#discussion_r468337783
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25738,6 +25738,10 @@ in
>  
>    adms = callPackage ../applications/science/electronics/adms { };
>  
> +  appcsxcad = libsForQt5.callPackage ../applications/science/electronics/appcsxcad {
> +    inherit (qt5) qtbase wrapQtAppsHook;

these should be given through the libsForQt5 package scope,
```suggestion
```
