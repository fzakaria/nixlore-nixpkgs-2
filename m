From: "ewok-old" <ewok-old@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carps-cups: init at unstable-2018-03-05
Date: Tue, 19 Jan 2021 15:00:52 +0000
Message-ID: <107313.rc560240950@nixpkgs.nixlore.dev>
In-Reply-To: <107313.rc560165595@nixpkgs.nixlore.dev>
References: <107313@nixpkgs.nixlore.dev> <107313.rc560165595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107313#discussion_r560240950
X-GitHub-Login: ewok-old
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

gpl3Plus. Updated, thank you!
