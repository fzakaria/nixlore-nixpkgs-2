From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pango: 1.50.4 -> 1.50.5
Date: Thu, 10 Mar 2022 16:27:43 +0000
Message-ID: <163517.rc823913822@nixpkgs.nixlore.dev>
In-Reply-To: <163517.patch.b9d521ebe520@nixpkgs.nixlore.dev>
References: <163517@nixpkgs.nixlore.dev> <163517.patch.b9d521ebe520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163517#discussion_r823913822
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pango/default.nix b/pkgs/development/libraries/pango/default.nix
> @@ -84,14 +86,6 @@ stdenv.mkDerivation rec {
>  
>    doCheck = false; # test-font: FAIL
>  
> -  postInstall = lib.optionalString withDocs ''

This is actually two issues, one fixed in pango 1.50.5 release and another one fixed in the Devhelp in GNOME 41, I would rather pick the relevant part of the [patch from GNOME 42.alpha PR](https://github.com/NixOS/nixpkgs/pull/160343/commits/5c7750f776e20522c5f4a5b97664648de7d9dd14).
