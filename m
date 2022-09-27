From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wireguard: add option to set firewall mark and mtu
Date: Tue, 27 Sep 2022 14:58:14 +0000
Message-ID: <189176.rc981360097@nixpkgs.nixlore.dev>
In-Reply-To: <189176.patch.0c704db698bb@nixpkgs.nixlore.dev>
References: <189176@nixpkgs.nixlore.dev> <189176.patch.0c704db698bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189176#discussion_r981360097
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -135,6 +135,8 @@ Available as [services.patroni](options.html#opt-services.patroni.enable).
>  
>  - `bsp-layout` no longer uses the command `cycle` to switch to other window layouts, as it got replaced by the commands `previous` and `next`.
>  
> +- The `networking.wireguard` module now can set the mtu on interfaces and have wireguard tag its packets with an fwmark.

```suggestion
- The `networking.wireguard` module now can set the mtu on interfaces and tag its packets with an fwmark.
```
