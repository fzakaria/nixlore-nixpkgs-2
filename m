From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add headscale module
Date: Fri, 28 Jan 2022 21:54:25 +0000
Message-ID: <157046.rc794913386@nixpkgs.nixlore.dev>
In-Reply-To: <157046.patch.00db4205fbb2@nixpkgs.nixlore.dev>
References: <157046@nixpkgs.nixlore.dev> <157046.patch.00db4205fbb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157046#discussion_r794913386
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -0,0 +1,476 @@
> [...]
> +      derp = {
> +        urls = mkOption {
> +          type = types.listOf types.str;
> +          default = [ "https://controlplane.tailscale.com/derpmap/default" ];
> +          description = ''
> +            List of urls containing DERP maps.
> +
> +            <link xlink:href="https://tailscale.com/blog/how-tailscale-works/"><literal>How Tailscale works</link>

this being xml those will not render as two paragraphs unless explicitly marked as such with `<para>` :(

(really hope the transition to markdown will happen soon enough, docbook is horrid)
