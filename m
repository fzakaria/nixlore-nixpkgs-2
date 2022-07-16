From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangareader: init at 2.0.4
Date: Sat, 16 Jul 2022 10:37:39 +0000
Message-ID: <181689.rc922664052@nixpkgs.nixlore.dev>
In-Reply-To: <181689.patch.0311e1acfdec@nixpkgs.nixlore.dev>
References: <181689@nixpkgs.nixlore.dev> <181689.patch.0311e1acfdec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181689#discussion_r922664052
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/mangareader/default.nix b/pkgs/applications/graphics/mangareader/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    ki18n
> +    kxmlgui
> +    kconfig
> +    karchive
> +    kcoreaddons
> +    kconfigwidgets
> +  ];
> +

```suggestion

  passthru.updateScript = nix-update-script {
    attrPath = pname;
  };
  
```
