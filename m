From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dhcpcd: Fix patch url
Date: Fri, 02 Apr 2021 00:41:57 +0000
Message-ID: <118264.rc606017048@nixpkgs.nixlore.dev>
In-Reply-To: <118264.rc605828998@nixpkgs.nixlore.dev>
References: <118264@nixpkgs.nixlore.dev> <118264.rc605828998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118264#discussion_r606017048
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dhcpcd/default.nix b/pkgs/tools/networking/dhcpcd/default.nix
> @@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
>  
>    patches = [
>      (fetchpatch {
> -      url = "https://roy.marples.name/cgit/dhcpcd.git/patch/?id=114870290a8d3d696bc4049c32eef3eed03d6070";
> +      url = "https://roy.marples.name/git/dhcpcd/patch/?id=114870290a8d3d696bc4049c32eef3eed03d6070";
>        sha256 = "0kzpwjh2gzvl5lvlnw6lis610p67nassk3apns68ga2pyxlky8qb";

~~@dshkyra the new hash is different and ofborg still uses the old.~~
