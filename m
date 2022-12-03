From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hp-uld: init at 1.00.39.12_00.15
Date: Sat, 03 Dec 2022 08:22:58 +0000
Message-ID: <166794.rc1038748753@nixpkgs.nixlore.dev>
In-Reply-To: <166794.patch.b6f570abd421@nixpkgs.nixlore.dev>
References: <166794@nixpkgs.nixlore.dev> <166794.patch.b6f570abd421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166794#discussion_r1038748753
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/hp-uld/default.nix b/pkgs/misc/cups/drivers/hp-uld/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +  dontPatchELF = true;
> +
> +  meta = with lib; {
> +    description = "HP Unified Linux Driver";
> +    homepage = "https://support.hp.com/us-en/drivers";
> +    downloadPage = "https://support.hp.com/us-en/drivers/selfservice/swdetails/hp-laser-100-printer-series/24494339/model/24494342/swItemId/ly-227001-2";
> +    license = licenses.unfree;
> +

can we get a maintainer? let us know if you are unwilling
