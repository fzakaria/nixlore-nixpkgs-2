From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnupg: fix bugs in EdDSA/YubiKey support
Date: Mon, 23 May 2022 20:32:16 +0000
Message-ID: <174184.rc879843417@nixpkgs.nixlore.dev>
In-Reply-To: <174184.patch.8c7a9b3557d2@nixpkgs.nixlore.dev>
References: <174184@nixpkgs.nixlore.dev> <174184.patch.8c7a9b3557d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174184#discussion_r879843417
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/23.nix b/pkgs/tools/security/gnupg/23.nix
> @@ -34,6 +34,8 @@ stdenv.mkDerivation rec {
>      ./tests-add-test-cases-for-import-without-uid.patch
>      ./allow-import-of-previously-known-keys-even-without-UI.patch
>      ./accept-subkeys-with-a-good-revocation-but-no-self-sig.patch
> +    ./0001-agent-Fix-signing-messages-over-475-bytes.patch

Have these been sent upstream? If so, please link to the submission.
