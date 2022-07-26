From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] portunus: init at 1.1.0-beta.2, nixos/portunus: init
Date: Tue, 26 Jul 2022 23:22:34 +0000
Message-ID: <182382.rc930490076@nixpkgs.nixlore.dev>
In-Reply-To: <182382.patch.49da90755b3c@nixpkgs.nixlore.dev>
References: <182382@nixpkgs.nixlore.dev> <182382.patch.49da90755b3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182382#discussion_r930490076
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/portunus.nix b/nixos/modules/services/misc/portunus.nix
> @@ -0,0 +1,280 @@
> [...]
> +
> +      tls = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Wether to enable LDAPS protocol.
> +          This also adds two entries to the <literal>/etc/hosts</literal> file to point <xref linkend="opt-services.portunus.domain"/> to localhost,
> +          so that cli's and programs can use ldaps protocol and verify the certificate without opening the firewall port for the protocol.

`s/cli's/CLIs/`?
