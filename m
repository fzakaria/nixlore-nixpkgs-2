From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphia: init at 2.2
Date: Thu, 25 Mar 2021 19:05:34 +0000
Message-ID: <117606.rc601767921@nixpkgs.nixlore.dev>
In-Reply-To: <117606.patch.dcfaa98677c1@nixpkgs.nixlore.dev>
References: <117606@nixpkgs.nixlore.dev> <117606.patch.dcfaa98677c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117606#discussion_r601767921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/graphia/default.nix b/pkgs/applications/science/misc/graphia/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  buildInputs = [ qt5.qtbase qt5.wrapQtAppsHook ];
> +
> +  meta = with lib; {
> +    description = "A visualisation tool for the creation and analysis of graphs.";
> +    homepage = "https://graphia.org";
> +    license = licenses.gpl3;
> +    maintainers = [ maintainers.bgamari ];
> +    platforms = [ "x86_64-linux" ];

```suggestion
    platforms = platforms.all;
```

upstream supports darwin, linux and windows.
