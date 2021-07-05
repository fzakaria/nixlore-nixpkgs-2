From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] applications/networking: /s/name/pname&version/
Date: Mon, 05 Jul 2021 21:17:54 +0000
Message-ID: <129359.rc664129265@nixpkgs.nixlore.dev>
In-Reply-To: <129359.patch.d3dfacfc2858@nixpkgs.nixlore.dev>
References: <129359@nixpkgs.nixlore.dev> <129359.patch.d3dfacfc2858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129359#discussion_r664129265
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/msn-pecan/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/msn-pecan/default.nix
> @@ -1,9 +1,10 @@
> [...]
>  
> -stdenv.mkDerivation {
> -  name = "pidgin-msn-pecan-0.1.4";
> +stdenv.mkDerivation rec {
> +  pname = "pidgin-msn-pecan";
> +  version = "0.1.4";
>    src = fetchurl {
> -    url = "http://msn-pecan.googlecode.com/files/msn-pecan-0.1.4.tar.bz2";

Unrelated: both URLs 404.
