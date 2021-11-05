From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Fri, 05 Nov 2021 14:38:19 +0000
Message-ID: <141883.rc743717653@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.a083ad8d3e7d@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.a083ad8d3e7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r743717653
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtwebkit.nix b/pkgs/development/libraries/qt-6/modules/qtwebkit.nix
> @@ -0,0 +1,73 @@
> [...]
> +      sha256 = "304636d4eccd81a14b6914d07b84c79ebb815288c76fe027b9ebff6ff24d5705";
> +    };
> +    postPatch = ''
> +      patchShebangs tests
> +    '';
> +    buildInputs = [ perl ];
> +  };
> +  usingAnnulenWebkitFork = lib.versionAtLeast qtbase.version "5.11.0";

```suggestion
```
This can be removed, right?
