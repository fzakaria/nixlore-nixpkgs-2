From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] paperless: Fix a few papercuts
Date: Sun, 04 Sep 2022 14:10:35 +0000
Message-ID: <189717.rc962320706@nixpkgs.nixlore.dev>
In-Reply-To: <189717.patch.f98011803ebb@nixpkgs.nixlore.dev>
References: <189717@nixpkgs.nixlore.dev> <189717.patch.f98011803ebb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189717#discussion_r962320706
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -288,7 +289,7 @@ in
>          AmbientCapabilities = "CAP_NET_BIND_SERVICE";
>          CapabilityBoundingSet = "CAP_NET_BIND_SERVICE";
>          # gunicorn needs setuid

nit:
```suggestion
        # gunicorn needs setuid, liblapack needs mbind
```
