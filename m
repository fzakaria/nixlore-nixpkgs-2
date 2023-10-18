From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mfcj5620dw: init at 3.0.1-1
Date: Wed, 18 Oct 2023 21:06:25 +0000
Message-ID: <225131.rc1364534665@nixpkgs.nixlore.dev>
In-Reply-To: <225131.patch.2136d190d3f9@nixpkgs.nixlore.dev>
References: <225131@nixpkgs.nixlore.dev> <225131.patch.2136d190d3f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225131#discussion_r1364534665
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/brother/mfcj5620dw/lpr.nix b/pkgs/misc/cups/drivers/brother/mfcj5620dw/lpr.nix
> @@ -0,0 +1,93 @@
> [...]
> +    cd $(mktemp -d)
> +    ln -s @out@/opt/brother/Printers/mfcj5620dw/lpd/brmfcj5620dwfilter_patched brmfc5620dwfilter_patched
> +    ln -s @out@/opt/brother/Printers/mfcj5620dw/inf/ImagingArea ImagingArea
> +    ln -s @out@/opt/brother/Printers/mfcj5620dw/inf/PaperDimension PaperDimension
> +    ./brmfc5620dwfilter_patched "$@"
> +  '';
> +
> +  installPhase = ''

Could you explain in better in general what is happening here?
