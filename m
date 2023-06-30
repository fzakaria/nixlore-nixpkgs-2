From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ast-grep: 0.5.2 -> 0.6.6
Date: Fri, 30 Jun 2023 22:46:14 +0000
Message-ID: <238693.rc1248326006@nixpkgs.nixlore.dev>
In-Reply-To: <238693.rc1241227391@nixpkgs.nixlore.dev>
References: <238693@nixpkgs.nixlore.dev> <238693.rc1241227391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238693#discussion_r1248326006
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/ast-grep/default.nix b/pkgs/development/tools/misc/ast-grep/default.nix
> @@ -6,16 +6,16 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "ast-grep";
> -  version = "0.5.2";
> +  version = "0.6.6";

Unfortunately checks fail on 7.0.0 and 7.0.1, probably related to the added stdin functionality.
