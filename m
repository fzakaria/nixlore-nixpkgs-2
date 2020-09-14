From: "uosis" <uosis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GnuPG: add scdaemon shared access patch
Date: Mon, 14 Sep 2020 15:24:27 +0000
Message-ID: <97951.rc488019759@nixpkgs.nixlore.dev>
In-Reply-To: <97951.rc487844340@nixpkgs.nixlore.dev>
References: <97951@nixpkgs.nixlore.dev> <97951.rc487844340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97951#discussion_r488019759
X-GitHub-Login: uosis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/22.nix b/pkgs/tools/security/gnupg/22.nix
> @@ -36,6 +36,7 @@ stdenv.mkDerivation rec {
>      ./tests-add-test-cases-for-import-without-uid.patch
>      ./allow-import-of-previously-known-keys-even-without-UI.patch
>      ./accept-subkeys-with-a-good-revocation-but-no-self-sig.patch
> +    ./scdaemon_shared-access.patch # https://github.com/GPGTools/MacGPG2/blob/dev/patches/gnupg/scdaemon_shared-access.patch

Added description with links. Let me know if you would like to see something more.
