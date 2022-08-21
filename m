From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hw-probe: init at 1.6.4
Date: Sun, 21 Aug 2022 22:39:33 +0000
Message-ID: <168787.rc950909391@nixpkgs.nixlore.dev>
In-Reply-To: <168787.patch.75424ac7939a@nixpkgs.nixlore.dev>
References: <168787@nixpkgs.nixlore.dev> <168787.patch.75424ac7939a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168787#discussion_r950909391
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/hw-probe/default.nix b/pkgs/tools/system/hw-probe/default.nix
> @@ -0,0 +1,142 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256:028wnhrbn10lfxwmcpzdbz67ygldimv7z1k1bm64ggclykvg5aim";
> +  };
> +
> +  makeFlags = [ "prefix=$(out)" ];
> +
> +  buildInputs = [ perl ];
> +  nativeBuildInputs = [ makeWrapper ];

```suggestion
  nativeBuildInputs = [ makeWrapper ];

  buildInputs = [ perl ];
```
