From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: fix build on darwin
Date: Wed, 10 Aug 2022 00:16:37 +0000
Message-ID: <185714.rc941903524@nixpkgs.nixlore.dev>
In-Reply-To: <185714.rc941226910@nixpkgs.nixlore.dev>
References: <185714@nixpkgs.nixlore.dev> <185714.rc941226910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185714#discussion_r941903524
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21650,7 +21650,7 @@ with pkgs;
>  
>    wcslib = callPackage ../development/libraries/science/astronomy/wcslib { };
>  
> -  webkitgtk = callPackage ../development/libraries/webkitgtk {
> +  webkitgtk = darwin.apple_sdk_11_0.callPackage ../development/libraries/webkitgtk {

Done.
