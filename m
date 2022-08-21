From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/apeloader: init
Date: Sun, 21 Aug 2022 12:25:40 +0000
Message-ID: <187509.rc950837723@nixpkgs.nixlore.dev>
In-Reply-To: <187509.rc950691901@nixpkgs.nixlore.dev>
References: <187509@nixpkgs.nixlore.dev> <187509.rc950691901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187509#discussion_r950837723
X-GitHub-Login: RaitoBezarius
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

Hm, tough question, obviously, it means 1.0, but if we do want to compare versions, 1.o and 1.1 are not easily comparable. I have no hard feelings on that, I would rather use 1.0 and convert the puns, but it might break tools such as ryan-tm's bot.
