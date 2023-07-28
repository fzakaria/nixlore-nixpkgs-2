From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.hnswlib: init at 0.7.0
Date: Fri, 28 Jul 2023 01:22:11 +0000
Message-ID: <245804.rc1276985536@nixpkgs.nixlore.dev>
In-Reply-To: <245804.patch.6e163ec9faca@nixpkgs.nixlore.dev>
References: <245804@nixpkgs.nixlore.dev> <245804.patch.6e163ec9faca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245804#discussion_r1276985536
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hnswlib/default.nix b/pkgs/development/python-modules/hnswlib/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    hash = "sha256-XXz0NIQ5dCGwcX2HtbK5NFTalP0TjLO6ll6TmH3oflI=";
> +  };
> +
> +  nativeBuildInputs = [
> +    numpy
> +    pybind11
> +    setuptools
> +    wheel

```suggestion
```
I think `wheel` is not needed here.
