From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctzpos-cups: init at 1.2.4
Date: Sat, 01 May 2021 18:27:34 +0000
Message-ID: <89882.rc624546793@nixpkgs.nixlore.dev>
In-Reply-To: <89882.rc531858576@nixpkgs.nixlore.dev>
References: <89882@nixpkgs.nixlore.dev> <89882.rc531858576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89882#discussion_r624546793
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/ctzpos-cups/default.nix b/pkgs/misc/cups/drivers/ctzpos-cups/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "ctzpos-cups";
> +  version = "1.2.4";
> +
> +  src = fetchurl {
> +    url = "https://www.citizen-systems.co.jp/english/support/download/printer/driver/cups/data_cups/${version}.0/ctzpos-cups-${version}-0.src.rpm";
> +    sha256 = "0lpligmhvvr0j39f5lc8f7y44zjry95d681wm65jw76alavfn1wa";

apparently it changed again (now it seems to be `05f6flh9m99dnbkzz3jvkva6nylj5zda25yi21wnd7pyd6d23qd7`)...
