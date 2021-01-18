From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mfcj835dwlpr: init at 3.0.1-1, mfcj835dw-cupswrapper: init at 3.0.0-1
Date: Mon, 18 Jan 2021 12:11:34 +0000
Message-ID: <94461.rc559523426@nixpkgs.nixlore.dev>
In-Reply-To: <94461.patch.bf7882ea25b5@nixpkgs.nixlore.dev>
References: <94461@nixpkgs.nixlore.dev> <94461.patch.bf7882ea25b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94461#discussion_r559523426
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/mfcj835dwcupswrapper/default.nix b/pkgs/misc/cups/drivers/mfcj835dwcupswrapper/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    #  --replace "/opt/brother/Printers/$``{printer_model``}/inf/br$``{printer_model``}rc" \
> +    #    "${mfcj835dwlpr}/opt/brother/Printers/mfcj835dw/inf/brmfcj835dwrc" \
> +    #  --replace "/opt/brother/$``{device_model``}/$``{printer_model``}/cupswrapper/brcupsconfpt1" \
> +    #    "$out/opt/brother/Printers/mfcj835dw/cupswrapper/brcupsconfpt1" \
> +    #  --replace "/usr/share/cups/model/Brother/brother_" "$out/opt/brother/Printers/mfcj835dw/cupswrapper/brother_"
> +    #substituteInPlace $CPUSFILTERFOLDER/brother_lpdwrapper_mfcj835dw \
> +    #  --replace "$``{printer_model``}" "mfcj835dw" \
> +    #  --replace "$``{printer_name``}" "MFCJ835DW"

I would prefer removing this.
