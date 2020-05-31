From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gem: init at 2020-03-26
Date: Sun, 31 May 2020 18:41:37 +0000
Message-ID: <89192.rc432972941@nixpkgs.nixlore.dev>
In-Reply-To: <89192.patch.8ea4f5dea393@nixpkgs.nixlore.dev>
References: <89192@nixpkgs.nixlore.dev> <89192.patch.8ea4f5dea393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89192#discussion_r432972941
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pd-plugins/gem/default.nix b/pkgs/applications/audio/pd-plugins/gem/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +      sha256 = "0gkzxv80rgg8lgp9av5qp6xng3ldhnbjz9d6r7ym784fw8yx41yj";
> +    })
> +  ];
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    pkgconfig
> +    puredata

I don't know what "pure" is, but are you sure this should be here?
