From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangareader: init at 2.0.4
Date: Sat, 16 Jul 2022 10:36:42 +0000
Message-ID: <181689.rc922664006@nixpkgs.nixlore.dev>
In-Reply-To: <181689.patch.0311e1acfdec@nixpkgs.nixlore.dev>
References: <181689@nixpkgs.nixlore.dev> <181689.patch.0311e1acfdec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181689#discussion_r922664006
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/mangareader/default.nix b/pkgs/applications/graphics/mangareader/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    karchive
> +    kcoreaddons
> +    kconfigwidgets
> +  ];
> +
> +  meta = with lib; {
> +    description = "Qt manga reader for local files";
> +    homepage = "https://github.com/g-fb/mangareader";

```suggestion
    homepage = "https://github.com/g-fb/mangareader";
    changelog = "https://github.com/g-fb/mangareader/releases/tag/${src.rev}"
```
