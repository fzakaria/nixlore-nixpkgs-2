From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/apeloader: init
Date: Sat, 20 Aug 2022 12:55:42 +0000
Message-ID: <187509.rc950692716@nixpkgs.nixlore.dev>
In-Reply-To: <187509.rc950691901@nixpkgs.nixlore.dev>
References: <187509@nixpkgs.nixlore.dev> <187509.rc950691901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187509#discussion_r950692716
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/apeloader-bin/default.nix b/pkgs/development/interpreters/apeloader-bin/default.nix
> @@ -0,0 +1,41 @@
> +{ stdenvNoCC, lib, fetchurl, cosmopolitan, nixosTests }:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "apeloader-bin";
> +  version = "1.o";

It is `1.o` in the source material. I am not sure exactly how to treat it however, it seems to be a pun on `1.0`.
