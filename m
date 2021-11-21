From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/invoiceplane: Init module and package for InvoicePlane at 1.5.11
Date: Sun, 21 Nov 2021 21:44:48 +0000
Message-ID: <146909.rc753858378@nixpkgs.nixlore.dev>
In-Reply-To: <146909.patch.c9c975853595@nixpkgs.nixlore.dev>
References: <146909@nixpkgs.nixlore.dev> <146909.patch.c9c975853595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146909#discussion_r753858378
X-GitHub-Login: aanderse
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

I have also done this before... for web apps maybe simply throwing everything in `$out` is better? Maybe we should come up with an "official" policy on what to do here? I'm not sure 🤷‍♂️
