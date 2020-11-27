From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluffychat: init at v0.20.0 [major wip]
Date: Fri, 27 Nov 2020 01:09:44 +0000
Message-ID: <101514.rc531290032@nixpkgs.nixlore.dev>
In-Reply-To: <101514.patch.820162cc810e@nixpkgs.nixlore.dev>
References: <101514@nixpkgs.nixlore.dev> <101514.patch.820162cc810e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101514#discussion_r531290032
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/fluffychat/default.nix b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    ninja
> +    pkgconfig
> +    flutter dart android-studio
> +
> +    utillinux
> +  ];

```suggestion
  nativeBuildInputs = [
    cmake
    ninja
    pkg-config
    flutter
    dart
    android-studio
    util-linux
  ];
```
