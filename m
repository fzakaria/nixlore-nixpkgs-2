From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] skhd: 0.3.5 -> 0.3.9
Date: Mon, 31 Jul 2023 21:06:25 +0000
Message-ID: <246285.rc1279878812@nixpkgs.nixlore.dev>
In-Reply-To: <246285.patch.a8b5053805b3@nixpkgs.nixlore.dev>
References: <246285@nixpkgs.nixlore.dev> <246285.patch.a8b5053805b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246285#discussion_r1279878812
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3941,7 +3941,7 @@ with pkgs;
>    reattach-to-user-namespace = callPackage ../os-specific/darwin/reattach-to-user-namespace { };
>  
>    skhd = callPackage ../os-specific/darwin/skhd {
> -    inherit (darwin.apple_sdk.frameworks) Carbon;
> +    inherit (darwin.apple_sdk.frameworks) Carbon Cocoa;

```suggestion
    inherit (darwin.apple_sdk_11_0.frameworks) Carbon Cocoa;
```
