From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] organicmaps: init at 2021-05-15
Date: Sun, 16 May 2021 23:23:14 +0000
Message-ID: <123259.rc633153592@nixpkgs.nixlore.dev>
In-Reply-To: <123259.patch.a85f8336bbf7@nixpkgs.nixlore.dev>
References: <123259@nixpkgs.nixlore.dev> <123259.patch.a85f8336bbf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123259#discussion_r633153592
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/organicmaps/default.nix b/pkgs/applications/misc/organicmaps/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +    qtsvg
> +    libGLU
> +    zlib
> +  ];
> +
> +  # Yes, this is PRE configure. The configure phase uses cmake
> +  preConfigure = ''
> +    bash ./configure.sh

```suggestion
    ./configure.sh
```
