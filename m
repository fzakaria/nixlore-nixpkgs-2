From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Python package set bootstrap update
Date: Wed, 17 May 2023 17:41:27 +0000
Message-ID: <232451.rc1196863731@nixpkgs.nixlore.dev>
In-Reply-To: <232451.patch.7203705c234b@nixpkgs.nixlore.dev>
References: <232451@nixpkgs.nixlore.dev> <232451.patch.7203705c234b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232451#discussion_r1196863731
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/installer/default.nix b/pkgs/development/python-modules/installer/default.nix
> @@ -1,36 +1,64 @@
> [...]
> +    flit-core
> +  ];
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    ls -lah

```suggestion
```
