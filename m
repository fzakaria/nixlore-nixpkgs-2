From: "palas" <palas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-201202w: init at 1.0.0
Date: Mon, 27 Oct 2025 13:23:37 +0000
Message-ID: <159393.rc2465659480@nixpkgs.nixlore.dev>
In-Reply-To: <159393.rc1607355732@nixpkgs.nixlore.dev>
References: <159393@nixpkgs.nixlore.dev> <159393.rc1607355732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159393#discussion_r2465659480
X-GitHub-Login: palas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/epson-201202w/default.nix b/pkgs/misc/drivers/epson-201202w/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  pname = "epson-201202w";
> +  version = "1.0.0";
> +
> +  src = fetchurl {
> +    # NOTE: Don't forget to update the webarchive link too!
> +    urls = [
> +      "http://download.ebz.epson.net/dsc/f/01/00/01/77/09/d9c270238d35e885c89b4686665b383be8308fb8/epson-inkjet-printer-201202w-${version}-1lsb3.2.src.rpm"
> +      "http://web.archive.org/web/20220212002603/http://download.ebz.epson.net/dsc/f/01/00/01/77/09/d9c270238d35e885c89b4686665b383be8308fb8/epson-inkjet-printer-201202w-1.0.0-1lsb3.2.src.rpm"

Addressed here: https://github.com/NixOS/nixpkgs/pull/159393/commits/259f921a9b98881e5814330f4847fd7d134d771d
