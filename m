From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyanrip: init at 0.7.0
Date: Fri, 30 Jul 2021 12:43:30 +0000
Message-ID: <132071.rc679895621@nixpkgs.nixlore.dev>
In-Reply-To: <132071.patch.919b0810d619@nixpkgs.nixlore.dev>
References: <132071@nixpkgs.nixlore.dev> <132071.patch.919b0810d619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132071#discussion_r679895621
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cyanrip/default.nix b/pkgs/applications/audio/cyanrip/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    sha256 = "0lgb92sfpf4w3nj5vlj6j7931mj2q3cmcx1app9snf853jk9ahmw";
> +  };
> +
> +  nativeBuildInputs = [ meson ninja pkg-config cmake ];
> +  buildInputs = [ ffmpeg libcdio libcdio-paranoia libmusicbrainz5 curl ];
> +
> +  enableParallelBuilding = true;
> +

```suggestion
```

already done by cmake.
