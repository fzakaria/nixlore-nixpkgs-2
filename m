From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxi-tools: init at 1.21
Date: Sat, 02 Jan 2021 20:21:18 +0000
Message-ID: <107227.rc550917473@nixpkgs.nixlore.dev>
In-Reply-To: <107227.patch.143091fae69a@nixpkgs.nixlore.dev>
References: <107227@nixpkgs.nixlore.dev> <107227.patch.143091fae69a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107227#discussion_r550917473
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/lxi-tools/default.nix b/pkgs/tools/networking/lxi-tools/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0rkp6ywsw2zv7hpbr12kba79wkcwqin7xagxxhd968rbfkfdxlwc";
> +  };
> +
> +  preConfigure = "./autogen.sh";
> +
> +  buildInputs = [ liblxi readline lua ];
> +  nativeBuildInputs = [ autoreconfHook pkgconfig ];

```suggestion
  nativeBuildInputs = [ autoreconfHook pkg-config ];

  buildInputs = [ liblxi readline lua ];
```
