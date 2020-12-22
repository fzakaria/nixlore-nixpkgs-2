From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.gitui: 0.10.1 -> 0.11.0
Date: Tue, 22 Dec 2020 18:33:51 +0000
Message-ID: <107401.rc547439185@nixpkgs.nixlore.dev>
In-Reply-To: <107401.patch.044cd65ef055@nixpkgs.nixlore.dev>
References: <107401@nixpkgs.nixlore.dev> <107401.patch.044cd65ef055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107401#discussion_r547439185
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/default.nix b/pkgs/applications/version-management/git-and-tools/default.nix
> @@ -201,6 +201,7 @@ let
>  
>    gitui = callPackage ./gitui {
>      inherit (darwin.apple_sdk.frameworks) Security AppKit;
> +    inherit (pkgs) openssl perl;

Is this really required? None of the other packages do that.
