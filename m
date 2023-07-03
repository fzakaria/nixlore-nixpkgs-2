From: "timgott" <timgott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New reproducibility NIX_CFLAGS_COMPILE breaks ccache caching
Date: Mon, 03 Jul 2023 21:29:26 +0000
Message-ID: <109033.c1619169666@nixpkgs.nixlore.dev>
In-Reply-To: <109033@nixpkgs.nixlore.dev>
References: <109033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109033#issuecomment-1619169666
X-GitHub-Login: timgott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can also enable that flag with an environment variable similar to how you set `CCACHE_DIR` according to https://nixos.wiki/wiki/CCache, by adding

```
export CCACHE_SLOPPINESS=random_seed
```

in `extraConfig`
