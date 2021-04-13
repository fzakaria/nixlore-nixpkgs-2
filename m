From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: 3.10.13 -> 3.16.5
Date: Tue, 13 Apr 2021 21:21:54 +0000
Message-ID: <119364.rc612785046@nixpkgs.nixlore.dev>
In-Reply-To: <119364.patch.0d195b7b42b6@nixpkgs.nixlore.dev>
References: <119364@nixpkgs.nixlore.dev> <119364.patch.0d195b7b42b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119364#discussion_r612785046
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
> @@ -1,37 +1,71 @@
> [...]
> +    qtbase
> +    qtsensors
> +    qca-qt5
> +    qtkeychain
> +    qscintilla
> +    qtserialport
> +    qtxmlpatterns
> +  ] ++ lib.optional withGrass grass ++ lib.optional withWebKit qtwebkit

```suggestion
  ] ++ lib.optional withGrass grass
  ++ lib.optional withWebKit qtwebkit
```
