From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-201401 init at 1.0.0
Date: Tue, 18 Jan 2022 08:38:34 +0000
Message-ID: <155451.rc786519152@nixpkgs.nixlore.dev>
In-Reply-To: <155451.rc786512304@nixpkgs.nixlore.dev>
References: <155451@nixpkgs.nixlore.dev> <155451.rc786512304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155451#discussion_r786519152
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/epson-201401w/default.nix b/pkgs/misc/drivers/epson-201401w/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  pname = "epson-201401w";
> +  inherit version;
> +
> +  src = fetchurl {
> +    # NOTE: Don't forget to update the webarchive link too!
> +    urls = [
> +      "https://download3.ebz.epson.net/dsc/f/03/00/03/45/41/92e9c9254f0ee4230a069545ba27ec2858a2c457/epson-inkjet-printer-201401w-1.0.0-1lsb3.2.src.rpm"
> +      "https://web.archive.org/web/https://download3.ebz.epson.net/dsc/f/03/00/03/45/41/92e9c9254f0ee4230a069545ba27ec2858a2c457/epson-inkjet-printer-201401w-1.0.0-1lsb3.2.src.rpm"

And webarchive link should contain timestamp.
