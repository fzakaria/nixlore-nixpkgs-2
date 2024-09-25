From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kresd: add RFC 42 style .settings [experimental]
Date: Wed, 25 Sep 2024 14:59:54 +0000
Message-ID: <154610.rc1775409118@nixpkgs.nixlore.dev>
In-Reply-To: <154610.patch.2600b9a4ebf8@nixpkgs.nixlore.dev>
References: <154610@nixpkgs.nixlore.dev> <154610.patch.2600b9a4ebf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154610#discussion_r1775409118
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/knot-resolver/manager.nix b/pkgs/servers/dns/knot-resolver/manager.nix
> @@ -0,0 +1,44 @@
> +{ lib, knot-resolver, writeText, python3 }:
> +
> +with python3.pkgs;
> +

```suggestion
```
