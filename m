From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] applications/networking: /s/name/pname&version/
Date: Mon, 12 Jul 2021 10:31:30 +0000
Message-ID: <129359.rc667814790@nixpkgs.nixlore.dev>
In-Reply-To: <129359.rc664129265@nixpkgs.nixlore.dev>
References: <129359@nixpkgs.nixlore.dev> <129359.rc664129265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129359#discussion_r667814790
X-GitHub-Login: Stunkymonkey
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

should we switch to: https://storage.googleapis.com/google-code-archive-downloads/v2/code.google.com/msn-pecan/msn-pecan-0.1.4.tar.bz2
or https://github.com/felipec/msn-pecan/releases/tag/v0.1.4 ?
