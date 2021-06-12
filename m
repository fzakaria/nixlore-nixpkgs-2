From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcre: enable utf-8
Date: Sat, 12 Jun 2021 16:15:09 +0000
Message-ID: <126627.rc650408708@nixpkgs.nixlore.dev>
In-Reply-To: <126627.patch.ed4769d3f461@nixpkgs.nixlore.dev>
References: <126627@nixpkgs.nixlore.dev> <126627.patch.ed4769d3f461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126627#discussion_r650408708
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pcre/default.nix b/pkgs/development/libraries/pcre/default.nix
> @@ -27,6 +27,7 @@ in stdenv.mkDerivation {
>    configureFlags = optional (!stdenv.hostPlatform.isRiscV && !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64)) "--enable-jit" ++ [
>      "--enable-unicode-properties"
>      "--disable-cpp"
> +    "--enable-utf8"

Does this just work on all arches or do we need some special handling?
