From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add issue template for unreproducible packages
Date: Sun, 25 Sep 2022 19:58:01 +0000
Message-ID: <192724.rc979450748@nixpkgs.nixlore.dev>
In-Reply-To: <192724.patch.2018f92ef25a@nixpkgs.nixlore.dev>
References: <192724@nixpkgs.nixlore.dev> <192724.patch.2018f92ef25a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192724#discussion_r979450748
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/unreproducible_package.md b/.github/ISSUE_TEMPLATE/unreproducible_package.md
> @@ -0,0 +1,27 @@
> [...]
> +Building this package twice does not produce the bit-by-bit identical result each time, making it harder to detect CI breaches. You can read more about this at https://reproducible-builds.org/ .
> +
> +Fixing bit-by-bit reproducibility also has additional advantages, such as avoiding hard-to-reproduce bugs, making content-addressed storage more effective and reducing rebuilds in such systems.
> +
> +### Steps To Reproduce
> +
> +    nix-build '<nixpkgs>' -A ... --check --keep-failed
> +

````suggestion

```
nix-build '<nixpkgs>' -A ... --check --keep-failed
```

````
easier to paste the logs and follows the other templates
