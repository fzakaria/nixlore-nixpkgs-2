From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mellowplayer: init at 3.6.4
Date: Wed, 08 Jul 2020 16:10:15 +0000
Message-ID: <92653.rc451661370@nixpkgs.nixlore.dev>
In-Reply-To: <92653.patch.f5d2b57462e6@nixpkgs.nixlore.dev>
References: <92653@nixpkgs.nixlore.dev> <92653.patch.f5d2b57462e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92653#discussion_r451661370
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mellowplayer/default.nix b/pkgs/applications/audio/mellowplayer/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    ++ (with qt5; [
> +      qtbase
> +      qtdeclarative
> +      qtgraphicaleffects
> +      qtquickcontrols2
> +      qttools
> +      qtwebengine
> +    ]);

```suggestion
  buildInputs = [
    libnotify
    qtbase
    qtdeclarative
    qtgraphicaleffects
    qtquickcontrols2
    qttools
    qtwebengine
  ];
```
