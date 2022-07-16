From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] strictdoc: init at 0.0.26
Date: Sat, 16 Jul 2022 21:49:00 +0000
Message-ID: <163964.rc922724470@nixpkgs.nixlore.dev>
In-Reply-To: <163964.patch.7b560da1dc98@nixpkgs.nixlore.dev>
References: <163964@nixpkgs.nixlore.dev> <163964.patch.7b560da1dc98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163964#discussion_r922724470
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/engineering/strictdoc/default.nix b/pkgs/applications/science/engineering/strictdoc/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +    homepage = "https://github.com/strictdoc-project/strictdoc";
> +    changelog = "https://github.com/strictdoc-project/strictdoc/releases";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ yuu ];
> +    # pyopenssl, a python dependency, is broken for darwin-aarch64.
> +    # https://github.com/NixOS/nixpkgs/issues/175875
> +    # https://github.com/pyca/pyopenssl/issues/873
> +    broken = stdenv.isDarwin && stdenv.isAarch64;

```suggestion
```

isn't that propagated? pyopenssl should still be marked broken on m1 macs.
