From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Wayland miscellany
Date: Tue, 16 Feb 2021 19:14:13 +0000
Message-ID: <113319.rc577072369@nixpkgs.nixlore.dev>
In-Reply-To: <113319.patch.baa730958207@nixpkgs.nixlore.dev>
References: <113319@nixpkgs.nixlore.dev> <113319.patch.baa730958207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113319#discussion_r577072369
X-GitHub-Login: fabaff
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

License seems to be [GPLv3+](https://github.com/bugaevc/wl-clipboard/blob/2c3cee1c8173d75b1411997b2c0f3e486194ac0c/src/util/misc.c#L5-L8).

```suggestion
    license = licenses.gpl3Plus;
```
