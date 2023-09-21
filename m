From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networkmanager: default firewallBackend to nftables, remove firewallBackend
Date: Thu, 21 Sep 2023 13:45:48 +0000
Message-ID: <240918.rc1333085498@nixpkgs.nixlore.dev>
In-Reply-To: <240918.patch.7fd7b57ddc11@nixpkgs.nixlore.dev>
References: <240918@nixpkgs.nixlore.dev> <240918.patch.7fd7b57ddc11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240918#discussion_r1333085498
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -217,6 +217,7 @@
>    order, or relying on `mkBefore` and `mkAfter`, but may impact users calling
>    `mkOrder n` with n ≤ 400.
>  
> +- `networking.networkmanager.firewallBackend` was removed as nixos is now using iptables-nftables-compat even when using iptables, therefore Networkmanager now uses the nftables backend unconditionally.

```suggestion
- `networking.networkmanager.firewallBackend` was removed as NixOS is now using iptables-nftables-compat even when using iptables, therefore Networkmanager now uses the nftables backend unconditionally.
```
