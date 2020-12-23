From: "yanganto" <yanganto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.gitui: 0.10.1 -> 0.11.0
Date: Wed, 23 Dec 2020 01:44:18 +0000
Message-ID: <107401.rc547594209@nixpkgs.nixlore.dev>
In-Reply-To: <107401.rc547439185@nixpkgs.nixlore.dev>
References: <107401@nixpkgs.nixlore.dev> <107401.rc547439185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107401#discussion_r547594209
X-GitHub-Login: yanganto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/default.nix b/pkgs/applications/version-management/git-and-tools/default.nix
> @@ -201,6 +201,7 @@ let
>  
>    gitui = callPackage ./gitui {
>      inherit (darwin.apple_sdk.frameworks) Security AppKit;
> +    inherit (pkgs) openssl perl;

Yes, it is in the `openssl-sys` build script, and I am not trace the who need `openssl-sys`.
