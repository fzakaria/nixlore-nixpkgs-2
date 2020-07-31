From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gem: init at 2020-03-26
Date: Fri, 31 Jul 2020 15:43:23 +0000
Message-ID: <89192.rc463686791@nixpkgs.nixlore.dev>
In-Reply-To: <89192.patch.8ea4f5dea393@nixpkgs.nixlore.dev>
References: <89192@nixpkgs.nixlore.dev> <89192.patch.8ea4f5dea393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89192#discussion_r463686791
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pd-plugins/gem/default.nix b/pkgs/applications/audio/pd-plugins/gem/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    })
> +  ];
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    pkg-config
> +    file
> +    libtool

Did you check whether `libtool` is necessary? It should be propagated by `autoreconfHook`.
