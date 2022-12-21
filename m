From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnupg: fix bugs in EdDSA/YubiKey support
Date: Wed, 21 Dec 2022 07:55:26 +0000
Message-ID: <174184.rc1054077016@nixpkgs.nixlore.dev>
In-Reply-To: <174184.rc879843417@nixpkgs.nixlore.dev>
References: <174184@nixpkgs.nixlore.dev> <174184.rc879843417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174184#discussion_r1054077016
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/23.nix b/pkgs/tools/security/gnupg/23.nix
> @@ -34,6 +34,8 @@ stdenv.mkDerivation rec {
>      ./tests-add-test-cases-for-import-without-uid.patch
>      ./allow-import-of-previously-known-keys-even-without-UI.patch
>      ./accept-subkeys-with-a-good-revocation-but-no-self-sig.patch
> +    ./0001-agent-Fix-signing-messages-over-475-bytes.patch

> > Have these been sent upstream? If so, please link to the submission.
> I believe @puckipedia has attempted to send these upstream, but their mailing list never picked up the messages. I can't upstream any of these myself, since I expect they'll hassle me about my name.

The other patches don't have a link to submission, and one of them doesn't apply on 2.4.0. See update to 2.4.0 at https://github.com/NixOS/nixpkgs/pull/207071 .
