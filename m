From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libexif: apply patches for CVE-2020-0196, CVE-2020-0452
Date: Sun, 08 Nov 2020 17:44:00 +0000
Message-ID: <103144.rc519455757@nixpkgs.nixlore.dev>
In-Reply-To: <103144.rc519453387@nixpkgs.nixlore.dev>
References: <103144@nixpkgs.nixlore.dev> <103144.rc519453387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103144#discussion_r519455757
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libexif/default.nix b/pkgs/development/libraries/libexif/default.nix
> @@ -11,6 +11,11 @@ stdenv.mkDerivation rec {
>      sha256 = "0mzndakdi816zcs13z7yzp7hj031p2dcyfq2p391r63d9z21jmy1";
>    };
>  
> +  patches = [
> +    ./CVE-2020-0196.patch

Yep, fixed.
