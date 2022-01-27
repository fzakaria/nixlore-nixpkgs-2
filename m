From: "polykernel" <polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: use structural settings
Date: Thu, 27 Jan 2022 02:09:00 +0000
Message-ID: <139075.rc793198587@nixpkgs.nixlore.dev>
In-Reply-To: <139075.rc792624511@nixpkgs.nixlore.dev>
References: <139075@nixpkgs.nixlore.dev> <139075.rc792624511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139075#discussion_r793198587
X-GitHub-Login: polykernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -537,35 +430,234 @@ in
> [...]
> +          <link xlink:href="https://nixos.org/manual/nix/stable/#sec-conf-file"/> or
> +          <citerefentry>
> +            <refentrytitle>nix.conf</refentrytitle>
> +            <manvolnum>5</manvolnum>
> +          </citerefentry> for avalaible options.
> +          The value declared here will be translated directly to the key-value pairs
> +          Nix expects. This is much more flexible than the plethora of options
> +          under <option>nix.*</option>, but lacks any type checking.

thanks, I tend to over-explain things a lot and I agree in this case the details are not necessary.
