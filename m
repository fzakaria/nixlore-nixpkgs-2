From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carps-cups: init at unstable-2018-03-05
Date: Tue, 19 Jan 2021 13:12:30 +0000
Message-ID: <107313.rc560165595@nixpkgs.nixlore.dev>
In-Reply-To: <107313.patch.795ecae08649@nixpkgs.nixlore.dev>
References: <107313@nixpkgs.nixlore.dev> <107313.patch.795ecae08649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107313#discussion_r560165595
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/carps-cups/default.nix b/pkgs/misc/cups/drivers/carps-cups/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  '';
> +
> +  buildInputs = [ cups ];
> +
> +  meta = with lib; {
> +    description = "CUPS Linux drivers for Canon printers";
> +    homepage = "http://www.canon.com/";
> +    license = licenses.gpl3;

gpl3Only or gpl3Plus?
