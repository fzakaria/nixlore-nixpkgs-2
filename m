From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.linux-pam: Remove no longer necessary musl patches.
Date: Tue, 09 Feb 2021 08:10:36 +0000
Message-ID: <112453.rc572670675@nixpkgs.nixlore.dev>
In-Reply-To: <112453.patch.da899edeecea@nixpkgs.nixlore.dev>
References: <112453@nixpkgs.nixlore.dev> <112453.patch.da899edeecea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112453#discussion_r572670675
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pam/default.nix b/pkgs/os-specific/linux/pam/default.nix
> @@ -11,17 +11,6 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-IB1AcwsRNbGzzeoJ8sKKxjTXMYHM0Bcs7d7jZJxXkvw=";
>    };
>  
> -  patches = lib.optionals (stdenv.hostPlatform.libc == "musl") [
> -    (fetchpatch {

Please remove fetchpatch from inputs.
