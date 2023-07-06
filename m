From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] groff: 1.22.4 -> 1.23.0
Date: Thu, 06 Jul 2023 17:38:24 +0000
Message-ID: <241870.rc1254738762@nixpkgs.nixlore.dev>
In-Reply-To: <241870.rc1254343471@nixpkgs.nixlore.dev>
References: <241870@nixpkgs.nixlore.dev> <241870.rc1254343471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241870#discussion_r1254738762
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/groff/default.nix b/pkgs/tools/text/groff/default.nix
> @@ -14,31 +14,15 @@
> [...]
>  
> -  # Parallel build is failing for missing depends. Known upstream as:
> -  #   https://savannah.gnu.org/bugs/?62084
> -  #   fixed, planned release: 1.23.0
> -  enableParallelBuilding = false;
> -
> -  patches = [
> -    ./0001-Fix-cross-compilation-by-looking-for-ar.patch

Correct, I went ahead and removed the ~~file~~patch from git. Thanks!
