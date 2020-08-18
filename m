From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: fix mailto-vulnerability
Date: Tue, 18 Aug 2020 15:59:13 +0000
Message-ID: <95758.rc472306504@nixpkgs.nixlore.dev>
In-Reply-To: <95758.patch.02eeabce4c32@nixpkgs.nixlore.dev>
References: <95758@nixpkgs.nixlore.dev> <95758.patch.02eeabce4c32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95758#discussion_r472306504
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xdg-utils/default.nix b/pkgs/tools/X11/xdg-utils/default.nix
> @@ -32,6 +32,10 @@ stdenv.mkDerivation rec {
>    # just needed when built from git
>    buildInputs = [ libxslt docbook_xml_dtd_412 docbook_xsl xmlto w3m ];
>  
> +  patches = [
> +    ./0001-xdg-email-remove-attachment-handling-from-mailto.patch

I will also upstream this. Don't have an account on freedesktop yet.
