From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lalrpop: set meta.mainProgram
Date: Sun, 13 Aug 2023 17:23:29 +0000
Message-ID: <248947.rc1292829130@nixpkgs.nixlore.dev>
In-Reply-To: <248947.patch.50308ec793f2@nixpkgs.nixlore.dev>
References: <248947@nixpkgs.nixlore.dev> <248947.patch.50308ec793f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248947#discussion_r1292829130
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/lalrpop/default.nix b/pkgs/development/tools/lalrpop/default.nix
> @@ -37,10 +37,11 @@ rustPlatform.buildRustPackage rec {
>    '';
>  
>    meta = with lib; {
> +    changelog = "https://github.com/lalrpop/lalrpop/blob/${src.rev}/RELEASES.md";

This is ugly.
Usually the first attribute of meta is description or homepage; the rest is in alphabetical order.
