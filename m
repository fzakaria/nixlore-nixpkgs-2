From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CuteMarkEd-NG: init at unstable-2021-07-29
Date: Wed, 06 Jul 2022 09:09:05 +0000
Message-ID: <178740.rc914604624@nixpkgs.nixlore.dev>
In-Reply-To: <178740.patch.ece2858b38ac@nixpkgs.nixlore.dev>
References: <178740@nixpkgs.nixlore.dev> <178740.patch.ece2858b38ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178740#discussion_r914604624
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/cutemarked-ng/default.nix b/pkgs/applications/office/cutemarked-ng/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  buildInputs = [
> +    qtwebengine
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace app/app.pro \
> +      --replace '$$[QT_INSTALL_BINS]/lrelease' "lrelease"
> +  '';

```suggestion
```
