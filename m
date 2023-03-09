From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geogram: init at 1.8.3
Date: Thu, 09 Mar 2023 21:02:11 +0000
Message-ID: <215728.rc1131600913@nixpkgs.nixlore.dev>
In-Reply-To: <215728.rc1106428796@nixpkgs.nixlore.dev>
References: <215728@nixpkgs.nixlore.dev> <215728.rc1106428796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215728#discussion_r1131600913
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

resolved in amended commit
