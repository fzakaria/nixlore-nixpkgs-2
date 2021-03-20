From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] macfuse-stubs: replace osxfuse 3.8.3
Date: Sat, 20 Mar 2021 07:24:36 +0000
Message-ID: <116958.rc598076568@nixpkgs.nixlore.dev>
In-Reply-To: <116958.rc598001815@nixpkgs.nixlore.dev>
References: <116958@nixpkgs.nixlore.dev> <116958.rc598001815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116958#discussion_r598076568
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19312,7 +19312,9 @@ in
>      inherit (pkgs.darwin.apple_sdk.frameworks) IOKit;
>    };
>  
> -  osxfuse = callPackage ../os-specific/darwin/osxfuse { };
> +  macfuse-stubs = callPackage ../os-specific/darwin/macfuse {

Fixed.
