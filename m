From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uptime-kuma: init package and module
Date: Wed, 28 Sep 2022 12:58:15 +0000
Message-ID: <189807.rc982372398@nixpkgs.nixlore.dev>
In-Reply-To: <189807.patch.cde1b1b3d078@nixpkgs.nixlore.dev>
References: <189807@nixpkgs.nixlore.dev> <189807.patch.cde1b1b3d078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189807#discussion_r982372398
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/uptime-kuma/update.sh b/pkgs/servers/monitoring/uptime-kuma/update.sh
> @@ -0,0 +1,29 @@
> [...]
> +node2nix \
> +  --nodejs-16 \
> +  --node-env ./node-env.nix \
> +  --output ./node-packages.nix \
> +  --lock "$store_src/package-lock.json" \
> +  --composition ./composition.nix
> +
> +

```suggestion
  --composition ./composition.nix
```
