From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sabnzbd: 3.7.2 -> 4.0.1
Date: Wed, 03 May 2023 11:31:52 +0000
Message-ID: <229573.rc1183566598@nixpkgs.nixlore.dev>
In-Reply-To: <229573.rc1183508575@nixpkgs.nixlore.dev>
References: <229573@nixpkgs.nixlore.dev> <229573.rc1183508575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229573#discussion_r1183566598
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sabctools/default.nix b/pkgs/development/python-modules/sabctools/default.nix
> @@ -5,28 +5,28 @@
> [...]
>  
>    meta = with lib; {
> -    description = "yEnc Decoding for Python 3";
> -    homepage = "https://github.com/sabnzbd/sabyenc/";
> -    license = licenses.lgpl3Plus;
> +    description = "C implementations of functions for use within SABnzbd";
> +    homepage = "https://github.com/sabnzbd/sabctools";
> +    license = licenses.gpl3Plus;

Oops, forgot to change that when I changed it to plus, thanks.
