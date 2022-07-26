From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termscp: 0.8.2 -> 0.9.0
Date: Tue, 26 Jul 2022 12:48:57 +0000
Message-ID: <182947.rc929922821@nixpkgs.nixlore.dev>
In-Reply-To: <182947.patch.1a322c85b75c@nixpkgs.nixlore.dev>
References: <182947@nixpkgs.nixlore.dev> <182947.patch.1a322c85b75c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182947#discussion_r929922821
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11140,7 +11140,7 @@ with pkgs;
>    termcolor = callPackage ../development/libraries/termcolor { };
>  
>    termscp = callPackage ../tools/networking/termscp {
> -    inherit (darwin.apple_sdk.frameworks) Foundation Security;
> +    inherit (darwin.apple_sdk.frameworks) Cocoa Foundation Security;

```suggestion
    inherit (darwin.apple_sdk.frameworks) Cocoa AppKit Foundation Security;
```
