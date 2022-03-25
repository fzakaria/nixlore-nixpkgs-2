From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jbang: 0.82.1 -> 0.92.2
Date: Fri, 25 Mar 2022 13:34:04 +0000
Message-ID: <165751.rc835274484@nixpkgs.nixlore.dev>
In-Reply-To: <165751.patch.cc229914748f@nixpkgs.nixlore.dev>
References: <165751@nixpkgs.nixlore.dev> <165751.patch.cc229914748f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165751#discussion_r835274484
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

Is there a reason not just update to the latest version and than drop this line?
