From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skribilo: 0.9.4 -> 0.9.5
Date: Mon, 30 Nov 2020 21:49:48 +0000
Message-ID: <105479.rc532925926@nixpkgs.nixlore.dev>
In-Reply-To: <105479.patch.aeedda95b410@nixpkgs.nixlore.dev>
References: <105479@nixpkgs.nixlore.dev> <105479.patch.aeedda95b410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105479#discussion_r532925926
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/skribilo/default.nix b/pkgs/tools/typesetting/skribilo/default.nix
> @@ -1,21 +1,30 @@
> [...]
> -
> -with stdenv.lib;
> -stdenv.mkDerivation rec {
> +, makeWrapper
> +}:
>  
> +let
>    pname = "skribilo";

```suggestion
```
