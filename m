From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megasync: 4.3.5.0 -> 4.4.0.0
Date: Fri, 09 Apr 2021 00:28:06 +0000
Message-ID: <114776.rc610230998@nixpkgs.nixlore.dev>
In-Reply-To: <114776.patch.c9b141a3b260@nixpkgs.nixlore.dev>
References: <114776@nixpkgs.nixlore.dev> <114776.patch.c9b141a3b260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114776#discussion_r610230998
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/megasync/default.nix b/pkgs/applications/misc/megasync/default.nix
> @@ -24,21 +25,30 @@
> [...]
> +      doxygen
> +      libtool
> +      lsb-release
> +      pkg-config
> +      qttools
> +      swig
> +      unzip
> +    ];

```suggestion
    autoconf
    automake
    doxygen
    libtool
    lsb-release
    pkg-config
    qttools
    swig
    unzip
  ];
```
