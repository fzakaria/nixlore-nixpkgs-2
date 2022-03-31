From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-21.11] mastodon: 3.4.6 -> 3.5.0
Date: Thu, 31 Mar 2022 11:25:47 +0000
Message-ID: <166544.rc839496503@nixpkgs.nixlore.dev>
In-Reply-To: <166544.patch.deb940da3f5a@nixpkgs.nixlore.dev>
References: <166544@nixpkgs.nixlore.dev> <166544.patch.deb940da3f5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166544#discussion_r839496503
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/mastodon.nix b/nixos/tests/web-apps/mastodon.nix
> @@ -0,0 +1,170 @@
> [...]
> +        extraHosts = hosts;
> +        firewall.allowedTCPPorts = [ 80 443 ];
> +      };
> +
> +      security = {
> +        acme = {
> +          acceptTerms = true;
> +          defaults.server = "https://ca.local:8443/acme/acme/directory";

```
The option `security.acme.defaults' does not exist.
```
