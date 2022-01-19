From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozillavpn: init at 2.7.1
Date: Wed, 19 Jan 2022 01:25:17 +0000
Message-ID: <147975.rc787278634@nixpkgs.nixlore.dev>
In-Reply-To: <147975.patch.abfcc2e0ffa1@nixpkgs.nixlore.dev>
References: <147975@nixpkgs.nixlore.dev> <147975.patch.abfcc2e0ffa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147975#discussion_r787278634
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mozillavpn/default.nix b/pkgs/tools/networking/mozillavpn/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +    python3.pkgs.pyyaml
> +    qmake
> +    qttools
> +    which
> +    wrapQtAppsHook
> +  ];
> +
> +  prePatch = ''

```suggestion
  postPatch = ''
```
