From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-201401w: init at 1.0.0
Date: Thu, 20 Jan 2022 16:23:11 +0000
Message-ID: <155464.rc788931724@nixpkgs.nixlore.dev>
In-Reply-To: <155464.patch.39b3e3fa2b3a@nixpkgs.nixlore.dev>
References: <155464@nixpkgs.nixlore.dev> <155464.patch.39b3e3fa2b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155464#discussion_r788931724
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/epson-201401w/default.nix b/pkgs/misc/drivers/epson-201401w/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  src = fetchurl {
> +    # NOTE: Don't forget to update the webarchive link too!
> +    urls = [
> +      "https://download3.ebz.epson.net/dsc/f/03/00/03/45/41/92e9c9254f0ee4230a069545ba27ec2858a2c457/epson-inkjet-printer-201401w-1.0.0-1lsb3.2.src.rpm"
> +      "https://web.archive.org/web/20200725175832/https://download3.ebz.epson.net/dsc/f/03/00/03/45/41/92e9c9254f0ee4230a069545ba27ec2858a2c457/epson-inkjet-printer-201401w-1.0.0-1lsb3.2.src.rpm"
> +    ];
> +
> +    sha256 = "0c60m1sd59s4sda38dc5nniwa7dh1b0kv1maajr0x9d38gqlyk3x";

```suggestion
    ];
    sha256 = "0c60m1sd59s4sda38dc5nniwa7dh1b0kv1maajr0x9d38gqlyk3x";
```
