From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch: 0.3.1 -> 0.4.0
Date: Fri, 15 Jan 2021 14:40:53 +0000
Message-ID: <109450.rc558350063@nixpkgs.nixlore.dev>
In-Reply-To: <109450.rc558337612@nixpkgs.nixlore.dev>
References: <109450@nixpkgs.nixlore.dev> <109450.rc558337612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109450#discussion_r558350063
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-prefetch/default.nix b/pkgs/tools/package-management/nix-prefetch/default.nix
> @@ -20,20 +20,6 @@ in stdenv.mkDerivation rec {
>      '';
>    };
>  
> -  patches = [
> -    # Fix compatibility with nixUnstable
> -    # https://github.com/msteen/nix-prefetch/pull/9
> -    (fetchpatch {

Done, thanks!
