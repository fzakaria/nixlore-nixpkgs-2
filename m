From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carps-cups: init at unstable-2018-03-05
Date: Mon, 18 Jan 2021 11:04:53 +0000
Message-ID: <107313.rc559485807@nixpkgs.nixlore.dev>
In-Reply-To: <107313.patch.795ecae08649@nixpkgs.nixlore.dev>
References: <107313@nixpkgs.nixlore.dev> <107313.patch.795ecae08649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107313#discussion_r559485807
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/carps-cups/default.nix b/pkgs/misc/cups/drivers/carps-cups/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    install -s rastertocarps $CUPSDIR/filter
> +    install -m 644 carps.drv $CUPSDATADIR/drv/
> +    install -m 644 carps.usb-quirks $CUPSDATADIR/usb/
> +  '';
> +
> +  buildInputs = [ cups ];
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
