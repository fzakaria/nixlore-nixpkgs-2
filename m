From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add issue template for unreproducible packages
Date: Sun, 25 Sep 2022 19:58:15 +0000
Message-ID: <192724.rc979450758@nixpkgs.nixlore.dev>
In-Reply-To: <192724.patch.2018f92ef25a@nixpkgs.nixlore.dev>
References: <192724@nixpkgs.nixlore.dev> <192724.patch.2018f92ef25a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192724#discussion_r979450758
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/unreproducible_package.md b/.github/ISSUE_TEMPLATE/unreproducible_package.md
> @@ -0,0 +1,27 @@
> [...]
> +
> +    nix-build '<nixpkgs>' -A ... --check --keep-failed
> +
> +You can use `diffoscope` to analyze the differences in the output of the two builds.
> +
> +To view the build log of the build that produced the artifact in the binary cache:
> +
> +    nix-store --read-log $(nix-instantiate '<nixpkgs>' -A ...)

````suggestion
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A ...)
```
````
