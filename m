From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/invoiceplane: Init module and package for InvoicePlane at 1.5.11
Date: Sun, 21 Nov 2021 21:45:15 +0000
Message-ID: <146909.rc753858412@nixpkgs.nixlore.dev>
In-Reply-To: <146909.patch.c9c975853595@nixpkgs.nixlore.dev>
References: <146909@nixpkgs.nixlore.dev> <146909.patch.c9c975853595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146909#discussion_r753858412
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/invoiceplane/default.nix b/pkgs/servers/web-apps/invoiceplane/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/share/invoiceplane
> +    cp -r * $out/share/invoiceplane
> +  '';
> +
> +  meta = with lib; {
> +    description = "Simple to use and highly versatile Open Source wiki software that doesn't require a database";

Bad copy+paste.
