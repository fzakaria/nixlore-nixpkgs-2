From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GnuPG: add scdaemon shared access patch
Date: Mon, 14 Sep 2020 11:35:51 +0000
Message-ID: <97951.rc487844340@nixpkgs.nixlore.dev>
In-Reply-To: <97951.patch.c7baca80d6c2@nixpkgs.nixlore.dev>
References: <97951@nixpkgs.nixlore.dev> <97951.patch.c7baca80d6c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97951#discussion_r487844340
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/22.nix b/pkgs/tools/security/gnupg/22.nix
> @@ -36,6 +36,7 @@ stdenv.mkDerivation rec {
>      ./tests-add-test-cases-for-import-without-uid.patch
>      ./allow-import-of-previously-known-keys-even-without-UI.patch
>      ./accept-subkeys-with-a-good-revocation-but-no-self-sig.patch
> +    ./scdaemon_shared-access.patch # https://github.com/GPGTools/MacGPG2/blob/dev/patches/gnupg/scdaemon_shared-access.patch

Please always add comments on new patches:

What does this patch do / why is it here, what's the upstream story for it (ideally linking to PRs, issues or discussions), and what is the condition of it being removed.
