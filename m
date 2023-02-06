From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bambootracker: 0.6.0 -> 0.6.1
Date: Mon, 06 Feb 2023 16:10:23 +0000
Message-ID: <214913.rc1097599326@nixpkgs.nixlore.dev>
In-Reply-To: <214913.patch.f1db792d8a58@nixpkgs.nixlore.dev>
References: <214913@nixpkgs.nixlore.dev> <214913.patch.f1db792d8a58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214913#discussion_r1097599326
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bambootracker/default.nix b/pkgs/applications/audio/bambootracker/default.nix
> @@ -2,38 +2,52 @@
> [...]
>    };
>  
> -  nativeBuildInputs = [ qmake qttools pkg-config ];
> +  nativeBuildInputs = [
> +    pkg-config
> +    qmake
> +    qttools
> +  ];

```suggestion
  nativeBuildInputs = [
    pkg-config
    qmake
    qttools
    wrapQtAppsHook
  ];
```
