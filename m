From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aaaaxy: init at 1.3.372
Date: Wed, 15 Mar 2023 17:55:38 +0000
Message-ID: <220361.rc1137537054@nixpkgs.nixlore.dev>
In-Reply-To: <220361.patch.60002cabc02d@nixpkgs.nixlore.dev>
References: <220361@nixpkgs.nixlore.dev> <220361.patch.60002cabc02d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220361#discussion_r1137537054
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/aaaaxy/default.nix b/pkgs/games/aaaaxy/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    install -Dm755 'aaaaxy' -t "$out/bin/"
> +    install -Dm444 'aaaaxy.svg' -t "$out/share/icons/hicolor/scalable/apps/"
> +    install -Dm644 'aaaaxy.png' -t "$out/share/icons/hicolor/128x128/apps/"
> +    install -Dm644 'aaaaxy.desktop' -t "$out/share/applications/"
> +    install -Dm644 'io.github.divverent.aaaaxy.metainfo.xml' -t "$out/share/metainfo/"
> +  '';
> +
> +  #nativeCheckInputs = [ xvfb-run ];

```suggestion
```
