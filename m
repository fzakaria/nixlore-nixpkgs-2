From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodeenv: allow versions higher than specified
Date: Thu, 06 Apr 2023 14:03:48 +0000
Message-ID: <204278.rc1159847160@nixpkgs.nixlore.dev>
In-Reply-To: <204278.patch.ae08ff7b7172@nixpkgs.nixlore.dev>
References: <204278@nixpkgs.nixlore.dev> <204278.patch.ae08ff7b7172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204278#discussion_r1159847160
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/xcodeenv/default.nix b/pkgs/development/mobile/xcodeenv/default.nix
> @@ -2,7 +2,7 @@
>  
>  rec {
>    composeXcodeWrapper = import ./compose-xcodewrapper.nix {

Why are we not using callPackage here?
