From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.orange3: init at 3.35.0
Date: Sun, 09 Jul 2023 00:26:48 +0000
Message-ID: <241537.rc1257390276@nixpkgs.nixlore.dev>
In-Reply-To: <241537.patch.da0c5289ccef@nixpkgs.nixlore.dev>
References: <241537@nixpkgs.nixlore.dev> <241537.patch.da0c5289ccef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241537#discussion_r1257390276
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orange-widget-base/default.nix b/pkgs/development/python-modules/orange-widget-base/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  propagatedBuildInputs = [
> +    pyqt5
> +    pyqtwebengine
> +    matplotlib
> +    orange-canvas-core
> +    pyqtgraph
> +    typing-extensions
> +  ];

```suggestion
  ] ++ lib.optionals stdenv.isDarwin [
    appnope
  ];
```
