From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lemmy: init 0.11.2
Date: Fri, 09 Jul 2021 10:23:23 +0000
Message-ID: <129723.rc666844750@nixpkgs.nixlore.dev>
In-Reply-To: <129723.patch.85b0c63ef2d9@nixpkgs.nixlore.dev>
References: <129723@nixpkgs.nixlore.dev> <129723.patch.85b0c63ef2d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129723#discussion_r666844750
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/lemmy/default.nix b/pkgs/servers/web-apps/lemmy/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    repo = "lemmy";
> +    rev = "3022c00a0bcd421f9732bd307fce804387268b59";
> +    sha256 = "sha256-wDRBeAYjPpAd3DL99fH4Yng994hGmAmxlBqzOeXTP88=";
> +  };
> +
> +  cargoSha256 = "sha256-7wF5mUjSeJvCNLZcR6XB31RX2RLOOEyTGpOQxg+NcWk=";
> +
> +  buildInputs = [ postgresql ] ++ lib.optionals stdenv.isDarwin [ libiconv Security ];

```suggestion
  buildInputs = [ postgresql ]
    ++ lib.optionals stdenv.isDarwin [ libiconv Security ];
```
