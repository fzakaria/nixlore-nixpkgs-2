From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: init at 0.2.0
Date: Tue, 28 Feb 2023 17:54:18 +0000
Message-ID: <218422.rc1120534149@nixpkgs.nixlore.dev>
In-Reply-To: <218422.patch.b93460e13404@nixpkgs.nixlore.dev>
References: <218422@nixpkgs.nixlore.dev> <218422.patch.b93460e13404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218422#discussion_r1120534149
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/rosenpass/default.nix b/pkgs/tools/networking/rosenpass/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  ];
> +
> +  # otherwise pkg-config tries to link non-existent dynamic libs during the
> +  # build of liboqs
> +  PKG_CONFIG_ALL_STATIC = true;
> +
> +  # nix defaults to building for aarch64 _without_ the armv8-a
> +  # crypto extensions, but liboqs depens on these

```suggestion
  # crypto extensions, but liboqs depends on these
```
