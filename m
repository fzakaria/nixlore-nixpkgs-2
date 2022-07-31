From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] powerpc64*: use --with-long-double-format=ieee
Date: Sun, 31 Jul 2022 09:02:39 +0000
Message-ID: <170215.rc933953032@nixpkgs.nixlore.dev>
In-Reply-To: <170215.rc933327226@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev> <170215.rc933327226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215#discussion_r933953032
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libffi/default.nix b/pkgs/development/libraries/libffi/default.nix
> @@ -22,6 +22,12 @@ stdenv.mkDerivation rec {
>    # files.
>    patches = [
>      ./libffi-powerpc64.patch
> +
> +    # merged upstream but unreleased

ed04a9429a58
