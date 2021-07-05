From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Arcan environment
Date: Mon, 05 Jul 2021 17:51:28 +0000
Message-ID: <128970.rc664071693@nixpkgs.nixlore.dev>
In-Reply-To: <128970.patch.09eacdb0dfb4@nixpkgs.nixlore.dev>
References: <128970@nixpkgs.nixlore.dev> <128970.patch.09eacdb0dfb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128970#discussion_r664071693
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/arcan/arcan.nix b/pkgs/desktops/arcan/arcan.nix
> @@ -0,0 +1,156 @@
> [...]
> +    xcbutil
> +    xcbutilwm
> +    xz
> +  ];
> +
> +  # INFO: According to the source code, the manpages need to be generated before
> +  # the configure phase
> +  preConfigure = lib.optional enableManpages ''

```suggestion
  preConfigure = lib.optionalString enableManpages ''
```
