From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add Plasma Mobile Gear 21.05
Date: Wed, 14 Jul 2021 01:22:49 +0000
Message-ID: <125156.rc669212890@nixpkgs.nixlore.dev>
In-Reply-To: <125156@nixpkgs.nixlore.dev>
References: <125156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125156#discussion_r669212890
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29612,6 +29626,14 @@ in
>  
>    plasma-pass = libsForQt5.callPackage ../tools/security/plasma-pass { };
>  
> +  plasma-camera = libsForQt5.callPackage ../applications/graphics/plasma-camera/default.nix {

```suggestion
  plasma-camera = libsForQt5.callPackage ../applications/graphics/plasma-camera {
```
