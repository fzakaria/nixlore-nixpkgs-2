From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jitterentropy: 3.3.1 -> 3.4.1
Date: Thu, 06 Jul 2023 15:58:07 +0000
Message-ID: <241671.rc1254637733@nixpkgs.nixlore.dev>
In-Reply-To: <241671.patch.1547a6c4a802@nixpkgs.nixlore.dev>
References: <241671@nixpkgs.nixlore.dev> <241671.patch.1547a6c4a802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241671#discussion_r1254637733
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jitterentropy/default.nix b/pkgs/development/libraries/jitterentropy/default.nix
> @@ -17,6 +17,7 @@ stdenv.mkDerivation rec {
>    hardeningDisable = [ "fortify" ]; # avoid warnings
>  
>    installFlags = [
> +    "INSTALL_STRIP=install"

Can you please add the comment from your PR description about cross compilation to the source code?
