From: "lionello" <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmd: disable whitespace-sensitive tests for binutils-2.39
Date: Thu, 01 Sep 2022 22:38:33 +0000
Message-ID: <189087.rc961155358@nixpkgs.nixlore.dev>
In-Reply-To: <189087.patch.ca4361d5ded2@nixpkgs.nixlore.dev>
References: <189087@nixpkgs.nixlore.dev> <189087.patch.ca4361d5ded2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189087#discussion_r961155358
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
> @@ -84,6 +84,13 @@ stdenv.mkDerivation rec {
>    postPatch =
>    ''
>      patchShebangs .
> +
> +    find | fgrep cdvecfill

Did you mean to leave this line in here?
