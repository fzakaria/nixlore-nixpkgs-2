From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] routedns: init at 0.1.5
Date: Wed, 25 May 2022 22:22:52 +0000
Message-ID: <174446.rc882160855@nixpkgs.nixlore.dev>
In-Reply-To: <174446.patch.829167bd27d6@nixpkgs.nixlore.dev>
References: <174446@nixpkgs.nixlore.dev> <174446.patch.829167bd27d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174446#discussion_r882160855
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/routedns.nix b/nixos/modules/services/networking/routedns.nix
> @@ -0,0 +1,82 @@
> [...]
> +            address = "127.0.0.1:53";
> +                   protocol = "udp";
> +                   resolver = "cloudflare-cached";
> +          };
> +          listeners.local-tcp = {
> +            address = "127.0.0.1:53";
> +                   protocol = "tcp";
> +                   resolver = "cloudflare-cached";

```suggestion
            protocol = "udp";
            resolver = "cloudflare-cached";
          };
          listeners.local-tcp = {
            address = "127.0.0.1:53";
            protocol = "tcp";
            resolver = "cloudflare-cached";
```
