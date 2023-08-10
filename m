From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zephyr-python-api: init at 0.0.3
Date: Thu, 10 Aug 2023 15:13:23 +0000
Message-ID: <244551.rc1290289751@nixpkgs.nixlore.dev>
In-Reply-To: <244551.patch.91f17d3ec8ba@nixpkgs.nixlore.dev>
References: <244551@nixpkgs.nixlore.dev> <244551.patch.91f17d3ec8ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244551#discussion_r1290289751
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zephyr-python-api/default.nix b/pkgs/development/python-modules/zephyr-python-api/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  nativeBuildInputs = [ setuptools ];
> +
> +  pythonImportsCheck = [ "zephyr" ];
> +
> +  meta = {
> +    homepage = "https://github.com/nassauwinter/zephyr-python-api";
> +    description = "This is a set of wrappers for Zephyr Scale (TM4J) REST API.";

```suggestion
    description = "A set of wrappers for Zephyr Scale (TM4J) REST API";
```
We should remove a trailing period and redundant expression.
https://nixos.org/manual/nixpkgs/stable/#var-meta-description
