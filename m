From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geogram: init at 1.8.3
Date: Wed, 15 Feb 2023 00:23:13 +0000
Message-ID: <215728.rc1106524347@nixpkgs.nixlore.dev>
In-Reply-To: <215728.rc1106428796@nixpkgs.nixlore.dev>
References: <215728@nixpkgs.nixlore.dev> <215728.rc1106428796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215728#discussion_r1106524347
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/geogram/default.nix b/pkgs/development/libraries/geogram/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +    mkdir -p $bin/bin
> +    mv -t $bin/bin $out/bin/*
> +    rmdir $out/bin
> +  '';
> +
> +  # The multiple output hook will remove $out during fixup, so we need to create it again
> +  # to prevent Nix from complaining it is missing

I will first need to make sure this is not because of my own fault :slightly_smiling_face:
Perhaps I misconfigured something, not sure. Parts of the multiple output machinery seem to operate in.. mysterious ways.
