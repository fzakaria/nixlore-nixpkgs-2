From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Sat, 16 Oct 2021 16:59:51 +0000
Message-ID: <141883.rc730287290@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.44c8606db862@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.44c8606db862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r730287290
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtgamepad.nix b/pkgs/development/libraries/qt-6/modules/qtgamepad.nix
> @@ -0,0 +1,9 @@
> +{ qtModule, qtbase, qtdeclarative, pkg-config }:
> +
> +qtModule {
> +  pname = "qtgamepad";
> +  qtInputs = [ qtbase qtdeclarative ];
> +  buildInputs = [ ];

```suggestion
```
