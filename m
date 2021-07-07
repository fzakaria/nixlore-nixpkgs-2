From: "musfay" <musfay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpick: init at 0.2.6
Date: Wed, 07 Jul 2021 19:39:10 +0000
Message-ID: <129516.rc665655825@nixpkgs.nixlore.dev>
In-Reply-To: <129516.patch.4bfe6ad113b6@nixpkgs.nixlore.dev>
References: <129516@nixpkgs.nixlore.dev> <129516.patch.4bfe6ad113b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129516#discussion_r665655825
X-GitHub-Login: musfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gpick/default.nix b/pkgs/tools/misc/gpick/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = name;
> +    rev = "${name}-${version}";
> +    sha256 = "sha256-Z67EJRtKJZLoTUtdMttVTLkzTV2F5rKZ96vaothLiFo=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
> +  buildInputs = [ boost pkg-config gtk3 ragel lua ];

```suggestion
  buildInputs = [ boost gtk3 ragel lua ];
```
