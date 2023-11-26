From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brscan5: 1.2.9-0 -> 1.3.0-0
Date: Sun, 26 Nov 2023 14:49:07 +0000
Message-ID: <254992.rc1405413790@nixpkgs.nixlore.dev>
In-Reply-To: <254992.patch.083770a4baf1@nixpkgs.nixlore.dev>
References: <254992@nixpkgs.nixlore.dev> <254992.patch.083770a4baf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254992#discussion_r1405413790
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/sane/backends/brscan5/default.nix b/pkgs/applications/graphics/sane/backends/brscan5/default.nix
> @@ -10,15 +10,15 @@ let
> [...]
>    pname = "brscan5";
> -  version = "1.2.9-0";
> +  version = "1.3.0-0";
>    src = {
>      "i686-linux" = fetchurl {
>        url = "https://download.brother.com/welcome/dlf104034/${pname}-${version}.i386.deb";
> -      sha256 = "ac23c9a435818955e7882ab06380adf346203ff4e45f384b40e84b8b29642f07";
> +      sha512 = "sha512-G6afTP6pf47FK2Zpl6Gm69W6nQp0JQ+npaJ8sWhQM98xBbN74kb/kCXhZ8tkYixzC+7EQm01R6lNajpmMoTT3w==";

we have no reason to use sha512 yet.
