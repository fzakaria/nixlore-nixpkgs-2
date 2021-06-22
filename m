From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grapejuice: init at 3.11.4
Date: Tue, 22 Jun 2021 00:40:18 +0000
Message-ID: <127397.rc655795630@nixpkgs.nixlore.dev>
In-Reply-To: <127397.patch.09a52f766264@nixpkgs.nixlore.dev>
References: <127397@nixpkgs.nixlore.dev> <127397.patch.09a52f766264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127397#discussion_r655795630
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/grapejuice/default.nix b/pkgs/games/grapejuice/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    cp -r src/grapejuice_common/assets/desktop/* $out/share/applications/
> +    cp -r src/grapejuice_common/assets/icons $out/share/
> +    cp src/grapejuice_common/assets/mime_xml/*.xml $out/share/mime/packages/
> +  '';
> +
> +  postPatch = ''
> +    substituteInPlace requirements.txt \
> +    --replace "PyGObject-stubs" ""

```suggestion
      --replace "PyGObject-stubs" ""
```
