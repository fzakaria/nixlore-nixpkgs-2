From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-drivers: Brother HL-L3230CDW driver version 1.0.2-0
Date: Fri, 14 Apr 2023 22:54:56 +0000
Message-ID: <222837.rc1167322113@nixpkgs.nixlore.dev>
In-Reply-To: <222837.patch.90e2c6f57031@nixpkgs.nixlore.dev>
References: <222837@nixpkgs.nixlore.dev> <222837.patch.90e2c6f57031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222837#discussion_r1167322113
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/hll3230cdw/default.nix b/pkgs/misc/cups/drivers/hll3230cdw/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  # sufficient space in the binaries to substitute a path in the store, so use
> +  # libredirect to get it to see the correct path.  The configuration binary
> +  # also uses this format string to print configuration locations.  Here the
> +  # wrapper output is processed to point into the correct location in the
> +  # store.
> +
> +  postFixup = ''
> +

```suggestion
```
