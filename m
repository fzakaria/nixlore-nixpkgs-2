From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xplugd: init at 1.4
Date: Sat, 24 Jul 2021 20:43:18 +0000
Message-ID: <131368.rc676042659@nixpkgs.nixlore.dev>
In-Reply-To: <131368.patch.3fe085cb14ea@nixpkgs.nixlore.dev>
References: <131368@nixpkgs.nixlore.dev> <131368.patch.3fe085cb14ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131368#discussion_r676042659
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xplugd/default.nix b/pkgs/tools/X11/xplugd/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    owner = "troglobit";
> +    repo = "xplugd";
> +    rev = "v${version}";
> +    sha256 = "11vjr69prrs4ir9c267zwq4g9liipzrqi0kmw1zg95dbn7r7zmql";
> +  };
> +
> +  nativeBuildInputs = with xorg; [ libX11 libXi libXrandr libXext ];
> +  buildInputs = [ pkgconfig autoreconfHook ];

```suggestion
  buildInputs = [ pkg-config autoreconfHook ];
```
