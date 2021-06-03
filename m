From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libraspberrypi: fix URL
Date: Thu, 03 Jun 2021 14:24:51 +0000
Message-ID: <125504.rc644839182@nixpkgs.nixlore.dev>
In-Reply-To: <125504.patch.3915d2fd27e2@nixpkgs.nixlore.dev>
References: <125504@nixpkgs.nixlore.dev> <125504.patch.3915d2fd27e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125504#discussion_r644839182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libraspberrypi/default.nix b/pkgs/development/libraries/libraspberrypi/default.nix
> @@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
>    patches = [
>      (fetchpatch {
>        # https://github.com/raspberrypi/userland/pull/670
> -      url = "https://github.com/raspberrypi/userland/pull/670/commits/37cb44f314ab1209fe2a0a2449ef78893b1e5f62.patch";
> +      url = "https://github.com/raspberrypi/userland/commit/37cb44f314ab1209fe2a0a2449ef78893b1e5f62.patch";
>        sha256 = "1fbrbkpc4cc010ji8z4ll63g17n6jl67kdy62m74bhlxn72gg9rw";

Did you verify that the hash is still correct?
