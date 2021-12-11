From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: introduce several new options
Date: Sat, 11 Dec 2021 01:03:15 +0000
Message-ID: <147973.rc767066031@nixpkgs.nixlore.dev>
In-Reply-To: <147973.patch.81a67a3353b0@nixpkgs.nixlore.dev>
References: <147973@nixpkgs.nixlore.dev> <147973.patch.81a67a3353b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147973#discussion_r767066031
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/vhost-options.nix b/nixos/modules/services/web-servers/caddy/vhost-options.nix
> @@ -1,28 +1,77 @@
> [...]
> +      description = ''
> +        A host of an existing Let's Encrypt certificate to use.
> +        This is mostly useful if you use DNS challenges but Caddy does not
> +        currently support your provider.
> +
> +        <emphasis>Note that this option does not create any certificates, nor it
> +        does add subdomains to existing ones – you will need to create them
> +        manually using <xref linkend="opt-security.acme.certs"/>.</emphasis>

You may also need to make a note here that it doesn't add caddy to the acme group nor make the cert's group caddy.
