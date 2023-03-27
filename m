From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-drivers: Brother HL-L3230CDW driver version 1.0.2-0
Date: Mon, 27 Mar 2023 23:05:24 +0000
Message-ID: <222837.rc1149868608@nixpkgs.nixlore.dev>
In-Reply-To: <222837.patch.90e2c6f57031@nixpkgs.nixlore.dev>
References: <222837@nixpkgs.nixlore.dev> <222837.patch.90e2c6f57031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222837#discussion_r1149868608
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/hll3230cdw/default.nix b/pkgs/misc/cups/drivers/hll3230cdw/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Brother HL-L3230CDW printer driver";
> +    license = licenses.unfree;
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    platforms = platforms.linux;
> +    homepage = "http://www.brother.com/";
> +    downloadPage = "https://support.brother.com/g/b/downloadend.aspx?c=us&lang=en&prod=hll3230cdw_us_eu_as&os=128&dlid=dlf103925_000&flang=4&type3=10283";

maintainers is missing
