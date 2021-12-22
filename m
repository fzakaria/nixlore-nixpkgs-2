From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dm-haiku: init at 0.0.5
Date: Wed, 22 Dec 2021 20:57:45 +0000
Message-ID: <151819.rc774175145@nixpkgs.nixlore.dev>
In-Reply-To: <151819.patch.ab64a1a9cbdd@nixpkgs.nixlore.dev>
References: <151819@nixpkgs.nixlore.dev> <151819.patch.ab64a1a9cbdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151819#discussion_r774175145
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/optax/default.nix b/pkgs/development/python-modules/optax/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    # These dirs are not packaged correctly
> +    rm -rf docs examples
> +  '';
> +
> +  pythonImportsCheck = [ "optax" ];
> +
> +  meta = with lib; {
> +    description = "Optax is a gradient processing and optimization library for JAX.";

```suggestion
    description = "Gradient processing and optimization library for JAX";
```
