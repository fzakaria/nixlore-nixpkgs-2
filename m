From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dns-over-https: init at 2.2.2
Date: Sat, 21 Nov 2020 22:45:16 +0000
Message-ID: <104530.rc528252151@nixpkgs.nixlore.dev>
In-Reply-To: <104530.patch.7c45821d4c56@nixpkgs.nixlore.dev>
References: <104530@nixpkgs.nixlore.dev> <104530.patch.7c45821d4c56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104530#discussion_r528252151
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dns-over-https.nix b/nixos/modules/services/networking/dns-over-https.nix
> @@ -0,0 +1,193 @@
> [...]
> +                { url = "https://cloudflare-dns.com/dns-query"; }
> +                # CloudFlare's resolver, bad ECS, good DNSSEC
> +                { url = "https://1.1.1.1/dns-query"; }
> +                # DNS.SB's resolver, good ECS, good DNSSEC
> +                { url = "https://doh.dns.sb/dns-query"; }
> +                # Quad9's resolver, bad ECS, good DNSSEC
> +                { url = "https://9.9.9.9/dns-query"; }
> +                # CloudFlare's resolver for Tor, available only with Tor

```suggestion
                # CloudFlare's resolver via Tor
```
