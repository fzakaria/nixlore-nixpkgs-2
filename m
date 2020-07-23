From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/molly-brown: init
Date: Thu, 23 Jul 2020 09:36:34 +0000
Message-ID: <92220.rc459328155@nixpkgs.nixlore.dev>
In-Reply-To: <92220.rc455707390@nixpkgs.nixlore.dev>
References: <92220@nixpkgs.nixlore.dev> <92220.rc455707390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92220#discussion_r459328155
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/molly-brown.nix b/nixos/modules/services/web-servers/molly-brown.nix
> @@ -0,0 +1,132 @@
> [...]
> +        Path to TLS certificate. An ACME certificate and key may be
> +        shared with an HTTP server, but only if molly-brown has
> +        permissions allowing it to read such keys.
> +
> +        As an example:
> +        <programlisting>
> +        security.acme.certs."example.com".allowKeysForGroup = true;
> +        users.users.molly-brown.extraGroups =

Works for me.
