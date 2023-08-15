From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Waf: refactor
Date: Tue, 15 Aug 2023 10:24:49 +0000
Message-ID: <249251.rc1294428380@nixpkgs.nixlore.dev>
In-Reply-To: <249251.rc1294188106@nixpkgs.nixlore.dev>
References: <249251@nixpkgs.nixlore.dev> <249251.rc1294188106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249251#discussion_r1294428380
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/saldl/default.nix b/pkgs/tools/networking/saldl/default.nix
> @@ -25,8 +24,8 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [
>      pkg-config
> -    wafHook
> -    python3
> +    waf.hook
> +    waf.python3

I was pondering initially this `python3` was here by other reasons besides `waf`.
