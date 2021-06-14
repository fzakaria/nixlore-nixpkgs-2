From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] [21.05] Staging next
Date: Mon, 14 Jun 2021 06:33:16 +0000
Message-ID: <126251.rc650678594@nixpkgs.nixlore.dev>
In-Reply-To: <126251.rc650673019@nixpkgs.nixlore.dev>
References: <126251@nixpkgs.nixlore.dev> <126251.rc650673019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126251#discussion_r650678594
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlite/tools.nix b/pkgs/development/libraries/sqlite/tools.nix
> @@ -4,11 +4,11 @@ let
> [...]
>      inherit pname;
> -    version = "3.35.2";
> +    version = "3.35.5";
>  
>      src = assert version == sqlite.version; fetchurl {
>        url = "https://sqlite.org/2021/sqlite-src-${archiveVersion version}.zip";
> -      sha256 = "00w7qggrdxpcrs4rfpqkjhcghi8pcx6zzjim9wlz6vsrxlr9dwva";
> +      sha256 = "9StypcMZw+UW7XqS4SMTmm6Hrwii3EPXdXck9hMubbA=";

Cross-ref: PR #124242.
