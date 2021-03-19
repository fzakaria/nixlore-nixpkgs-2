From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] macfuse-stubs: replace osxfuse 3.8.3
Date: Fri, 19 Mar 2021 22:17:34 +0000
Message-ID: <116958.rc598001815@nixpkgs.nixlore.dev>
In-Reply-To: <116958.patch.fa6c8b656b72@nixpkgs.nixlore.dev>
References: <116958@nixpkgs.nixlore.dev> <116958.patch.fa6c8b656b72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116958#discussion_r598001815
X-GitHub-Login: SuperSandro2000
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

Please add an alias to aliases.nix.
