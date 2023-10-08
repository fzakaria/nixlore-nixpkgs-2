From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] candy-icons: init at unstable-2023-12-31
Date: Sun, 08 Oct 2023 18:25:12 +0000
Message-ID: <259294.rc1349757399@nixpkgs.nixlore.dev>
In-Reply-To: <259294.patch.a6fb8814b193@nixpkgs.nixlore.dev>
References: <259294@nixpkgs.nixlore.dev> <259294.patch.a6fb8814b193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259294#discussion_r1349757399
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/candy-icons/package.nix b/pkgs/by-name/ca/candy-icons/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hash = "sha256-NCXxH04GvrPE5mQO7JrU6SkjA+BaZokhyjKsm8m9p3g=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/share/icons/candy-icons
> +    cp -r . $out/share/icons/candy-icons

```suggestion
    cp -r . $out/share/icons/candy-icons
    gtk-update-icon-cache $out/share/icons/candy-icons
```
