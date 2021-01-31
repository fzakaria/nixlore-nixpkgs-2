From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovito: init at 3.4.0
Date: Sun, 31 Jan 2021 13:50:16 +0000
Message-ID: <111396.rc567429452@nixpkgs.nixlore.dev>
In-Reply-To: <111396.patch.6873dc234128@nixpkgs.nixlore.dev>
References: <111396@nixpkgs.nixlore.dev> <111396.patch.6873dc234128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111396#discussion_r567429452
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ovito/default.nix b/pkgs/applications/graphics/ovito/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    ffmpeg
> +    python
> +    qtbase qtsvg qttools qscintilla
> +  ];
> +
> +  meta = with lib; {
> +    description = "Scientific visualization and analysis software for atomistic and particle simulation data";
> +    homepage = https://ovito.org;

```suggestion
    homepage = "https://ovito.org";
```
