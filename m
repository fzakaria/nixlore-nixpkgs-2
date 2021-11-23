From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/invoiceplane: Init module and package for InvoicePlane at 1.5.11
Date: Tue, 23 Nov 2021 12:39:54 +0000
Message-ID: <146909.rc755083908@nixpkgs.nixlore.dev>
In-Reply-To: <146909.rc753858378@nixpkgs.nixlore.dev>
References: <146909@nixpkgs.nixlore.dev> <146909.rc753858378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146909#discussion_r755083908
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/invoiceplane/default.nix b/pkgs/servers/web-apps/invoiceplane/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    owner = "InvoicePlane";
> +    repo = "InvoicePlane";
> +    rev = "v${version}";
> +    sha256 = "0cnkgp4kirsp63yipb8n1f6x3fjmyb7zjgx6sij9cpsg924sf6nx";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/share/invoiceplane

Guess that's better to put everything in $out. Even though Dokuwiki and Wordpress are doing it like this.
