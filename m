From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: fix mailto-vulnerability
Date: Thu, 26 Nov 2020 16:42:52 +0000
Message-ID: <95758.rc531141761@nixpkgs.nixlore.dev>
In-Reply-To: <95758.patch.02eeabce4c32@nixpkgs.nixlore.dev>
References: <95758@nixpkgs.nixlore.dev> <95758.patch.02eeabce4c32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95758#discussion_r531141761
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xdg-utils/default.nix b/pkgs/tools/X11/xdg-utils/default.nix
> @@ -32,6 +32,14 @@ stdenv.mkDerivation rec {
>    # just needed when built from git
>    buildInputs = [ libxslt docbook_xml_dtd_412 docbook_xsl xmlto w3m ];
>  
> +  patches = [
> +    # https://gitlab.freedesktop.org/xdg/xdg-utils/-/merge_requests/28
> +    (fetchpatch {

@Mic92 please remove the trailing whitespace here
