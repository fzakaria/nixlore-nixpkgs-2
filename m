From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ite-backlight: init at v1.1
Date: Thu, 09 Sep 2021 00:28:33 +0000
Message-ID: <137129.rc704863621@nixpkgs.nixlore.dev>
In-Reply-To: <137129.patch.1f9733a07780@nixpkgs.nixlore.dev>
References: <137129@nixpkgs.nixlore.dev> <137129.patch.1f9733a07780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137129#discussion_r704863621
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/ite-backlight/default.nix b/pkgs/misc/ite-backlight/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    pkg-config
> +    meson
> +    cpp-gsl
> +    boost
> +  ];
> +
> +  buildInputs = [
> +    libusb

`libusb` is an alias of `libusb1`.

```suggestion
    libusb1
```
