From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnupg: fix bugs in EdDSA/YubiKey support
Date: Mon, 23 May 2022 20:33:45 +0000
Message-ID: <174184.rc879844356@nixpkgs.nixlore.dev>
In-Reply-To: <174184.rc879843417@nixpkgs.nixlore.dev>
References: <174184@nixpkgs.nixlore.dev> <174184.rc879843417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174184#discussion_r879844356
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/23.nix b/pkgs/tools/security/gnupg/23.nix
> @@ -34,6 +34,8 @@ stdenv.mkDerivation rec {
>      ./tests-add-test-cases-for-import-without-uid.patch
>      ./allow-import-of-previously-known-keys-even-without-UI.patch
>      ./accept-subkeys-with-a-good-revocation-but-no-self-sig.patch
> +    ./0001-agent-Fix-signing-messages-over-475-bytes.patch

I believe @puckipedia has attempted to send these upstream, but their mailing list never picked up the messages. I can't upstream any of these myself, since I expect they'll hassle me about my name.
