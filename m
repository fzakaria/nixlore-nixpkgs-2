From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jbang: 0.82.1 -> 0.92.2
Date: Fri, 25 Mar 2022 13:34:27 +0000
Message-ID: <165751.rc835274781@nixpkgs.nixlore.dev>
In-Reply-To: <165751.rc835274484@nixpkgs.nixlore.dev>
References: <165751@nixpkgs.nixlore.dev> <165751.rc835274484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165751#discussion_r835274781
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jbang/default.nix b/pkgs/development/tools/jbang/default.nix
> @@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
>    installPhase = ''
>      runHook preInstall
>      rm bin/jbang.{cmd,ps1}
> -    rmdir tmp
> +    rm -rf tmp

if someone want than an older version, they could just put the rm back in an override.
