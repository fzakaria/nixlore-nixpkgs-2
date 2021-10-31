From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sierra-breeze-enhanced: init at 1.0.3
Date: Sun, 31 Oct 2021 14:23:22 +0000
Message-ID: <143696.rc739818123@nixpkgs.nixlore.dev>
In-Reply-To: <143696.patch.c8ea4705dd17@nixpkgs.nixlore.dev>
References: <143696@nixpkgs.nixlore.dev> <143696.patch.c8ea4705dd17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143696#discussion_r739818123
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/kwin-decorations/sierra-breeze-enhanced/default.nix b/pkgs/data/themes/kwin-decorations/sierra-breeze-enhanced/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    "-DBUILD_TESTING=OFF"
> +    "-DKDE_INSTALL_USE_QT_SYS_PATHS=ON"
> +  ];
> +
> +  meta = with lib; {
> +    description = "OSX-like window decoration for KDE Plasma written in C++";
> +    homepage = "https://github.com/kupiqu/SierraBreezeEnhanced";
> +    downloadPage = "https://github.com/kupiqu/SierraBreezeEnhanced/releases";

```suggestion
```
