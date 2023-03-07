From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linvstmanager: init at 1.1.1
Date: Tue, 07 Mar 2023 20:39:39 +0000
Message-ID: <219919.rc1128559673@nixpkgs.nixlore.dev>
In-Reply-To: <219919.patch.c051db62ce63@nixpkgs.nixlore.dev>
References: <219919@nixpkgs.nixlore.dev> <219919.patch.c051db62ce63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219919#discussion_r1128559673
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/linvstmanager/default.nix b/pkgs/applications/audio/linvstmanager/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-K6eugimMy/MZgHYkg+zfF8DDqUuqqoeymxHtcFGu2Uk=";
> +  };
> +
> +  buildInputs = [
> +    cmake
> +    qt5.qtbase
> +    qt5.wrapQtAppsHook
> +  ];

```suggestion
  nativeBuildInputs = [
    cmake
    wrapQtAppsHook
  ];

  buildInputs = [
    qtbase
  ];
```
