From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mfcj5620dw: init at 3.0.1-1
Date: Wed, 18 Oct 2023 21:00:37 +0000
Message-ID: <225131.rc1364529668@nixpkgs.nixlore.dev>
In-Reply-To: <225131.patch.2136d190d3f9@nixpkgs.nixlore.dev>
References: <225131@nixpkgs.nixlore.dev> <225131.patch.2136d190d3f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225131#discussion_r1364529668
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/brother/mfcj5620dw/cupswrapper.nix b/pkgs/misc/cups/drivers/brother/mfcj5620dw/cupswrapper.nix
> @@ -0,0 +1,64 @@
> [...]
> +    cp brcupsconfig/brcupsconfig $TARGETFOLDER
> +    cp cupswrapper/cupswrappermfcj5620dw $TARGETFOLDER
> +    cp ppd/brother_mfcj5620dw_printer_en.ppd $PPDFOLDER
> +
> +    ln -s ${mfcj5620dwlpr}/lib/cups/filter/brother_lpdwrapper_mfcj5620dw $FILTERFOLDER/
> +  '';
> +
> +  cleanPhase = ''

What is this used for?
