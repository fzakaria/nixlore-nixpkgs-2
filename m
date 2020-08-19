From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Upgrade tensorflow (binary) to version 2.2.0
Date: Wed, 19 Aug 2020 08:03:06 +0000
Message-ID: <95736.rc472834296@nixpkgs.nixlore.dev>
In-Reply-To: <95736.patch.5b3cb24d9703@nixpkgs.nixlore.dev>
References: <95736@nixpkgs.nixlore.dev> <95736.patch.5b3cb24d9703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95736#discussion_r472834296
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorboard-plugin-wit/default.nix b/pkgs/development/python-modules/tensorboard-plugin-wit/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  # Tests require too many extra dependencies
> +  doCheck = false;
> +
> +  meta = {
> +    homepage = https://github.com/tensorflow/addons;
> +    description = "Useful extra functionality for TensorFlow 2.x maintained by SIG-addons";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ vladmaraev ];

Please add maintainer in a separate commit
```
maintainers: add <name>
```
```
undefined variable 'vladmaraev' at /var/lib/ofborg/checkout/rep
```
