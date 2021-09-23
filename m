From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnudatalanguage: Init at 1.0.0
Date: Thu, 23 Sep 2021 19:03:42 +0000
Message-ID: <107056.rc715074880@nixpkgs.nixlore.dev>
In-Reply-To: <107056.patch.d80b0c01711f@nixpkgs.nixlore.dev>
References: <107056@nixpkgs.nixlore.dev> <107056.patch.d80b0c01711f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107056#discussion_r715074880
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/gnudatalanguage/default.nix b/pkgs/development/interpreters/gnudatalanguage/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +    libjpeg
> +    libtirpc
> +  ]
> +  ++ (lib.optional enableXWin xorg.libX11)
> +  ++ (lib.optional enableWX wxWidgets)
> +  ++ (lib.optional enableMPI libraryMPI)
> +  ++ (lib.optional enableSzip szip)
> +  ;

```suggestion
  ] ++ lib.optional enableXWin xorg.libX11
  ++ lib.optional enableWX wxWidgets
  ++ lib.optional enableMPI libraryMPI
  ++ lib.optional enableSzip szip;
```
