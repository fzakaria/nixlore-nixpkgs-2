From: "dwoffinden" <dwoffinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dns-over-https: init at 2.2.2
Date: Sun, 22 Nov 2020 10:45:33 +0000
Message-ID: <104530.rc528316381@nixpkgs.nixlore.dev>
In-Reply-To: <104530.rc528252151@nixpkgs.nixlore.dev>
References: <104530@nixpkgs.nixlore.dev> <104530.rc528252151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104530#discussion_r528316381
X-GitHub-Login: dwoffinden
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

Thanks, was copied from the upstream example
