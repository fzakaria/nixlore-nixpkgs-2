From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] savvycan: init at v208
Date: Thu, 13 Apr 2023 13:56:34 +0000
Message-ID: <226008.rc1165562964@nixpkgs.nixlore.dev>
In-Reply-To: <226008.patch.feb891893453@nixpkgs.nixlore.dev>
References: <226008@nixpkgs.nixlore.dev> <226008.patch.feb891893453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226008#discussion_r1165562964
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sniffers/savvycan/default.nix b/pkgs/applications/networking/sniffers/savvycan/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  };
> +
> +
> +  # programs and libraries used by the new derivation at run-time
> +  buildInputs = [ qmake qtbase ];
> +
> +  # programs and libraries used by the new derivation at build-time
> +  nativeBuildInputs = [ wrapQtAppsHook qttools qtserialbus qtserialport qtdeclarative ];

```suggestion
  nativeBuildInputs = [ qmake wrapQtAppsHook ];
```
