From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dovecot: 2.3.13 -> 2.3.14, dovecot_pigeonhole: 0.5.13 -> 0.5.14
Date: Sat, 06 Mar 2021 03:11:55 +0000
Message-ID: <115153.rc588823198@nixpkgs.nixlore.dev>
In-Reply-To: <115153.rc588799647@nixpkgs.nixlore.dev>
References: <115153@nixpkgs.nixlore.dev> <115153.rc588799647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115153#discussion_r588823198
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/dovecot/default.nix b/pkgs/servers/mail/dovecot/default.nix
> @@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
>  
>    src = fetchurl {
>      url = "https://dovecot.org/releases/2.3/${pname}-${version}.tar.gz";

I don't except them to release 2.4 anytime soon, but why not. Also soft-coded it in pigeonhole.
