From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Wayland miscellany
Date: Tue, 16 Feb 2021 19:33:14 +0000
Message-ID: <113319.rc577083416@nixpkgs.nixlore.dev>
In-Reply-To: <113319.rc577072369@nixpkgs.nixlore.dev>
References: <113319@nixpkgs.nixlore.dev> <113319.rc577072369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113319#discussion_r577083416
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wl-clipboard/default.nix b/pkgs/tools/wayland/wl-clipboard/default.nix
> @@ -16,8 +23,8 @@ stdenv.mkDerivation rec {
>    buildInputs = [ wayland ];
>  
>    meta = with lib; {
> -    description = "Command-line copy/paste utilities for Wayland";
>      homepage = "https://github.com/bugaevc/wl-clipboard";
> +    description = "Command-line copy/paste utilities for Wayland";
>      license = licenses.gpl3;

I will add this as a new commit.
