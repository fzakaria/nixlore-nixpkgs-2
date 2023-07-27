From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.bentoml: init at 1.0.22
Date: Thu, 27 Jul 2023 02:09:53 +0000
Message-ID: <245377.rc1275655562@nixpkgs.nixlore.dev>
In-Reply-To: <245377.patch.b79b3bbcf6af@nixpkgs.nixlore.dev>
References: <245377@nixpkgs.nixlore.dev> <245377.patch.b79b3bbcf6af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245377#discussion_r1275655562
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bentoml/default.nix b/pkgs/development/python-modules/bentoml/default.nix
> @@ -0,0 +1,195 @@
> [...]
> +  passthru.optional-dependencies = optional-dependencies;
> +
> +  pythonImportsCheck = [ "bentoml" ];
> +
> +  # tests try to install additional requirements with pip
> +  # I'm sure there is a way to override that at some point
> +  doCheck = false;
> +

```suggestion
```
