From: "novmar" <novmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jitsi-meet and prosody Added ownerallowkick patch and all_owners module
Date: Sun, 23 Jan 2022 18:32:20 +0000
Message-ID: <155755.rc790313903@nixpkgs.nixlore.dev>
In-Reply-To: <155755.rc789281904@nixpkgs.nixlore.dev>
References: <155755@nixpkgs.nixlore.dev> <155755.rc789281904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155755#discussion_r790313903
X-GitHub-Login: novmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
> @@ -1,11 +1,13 @@
>  { stdenv, fetchurl, lib, libidn, openssl, makeWrapper, fetchhg
>  , lua
> +, pkgs

Fixed
