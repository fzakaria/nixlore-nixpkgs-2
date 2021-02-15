From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zsjed: init at 0.3
Date: Mon, 15 Feb 2021 00:32:30 +0000
Message-ID: <112959.rc575890974@nixpkgs.nixlore.dev>
In-Reply-To: <112959.rc575889505@nixpkgs.nixlore.dev>
References: <112959@nixpkgs.nixlore.dev> <112959.rc575889505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112959#discussion_r575890974
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zsjed/default.nix b/pkgs/tools/misc/zsjed/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    coreutils # sort
> +    findutils
> +    gawk
> +  ];
> +

I guess, it's in stdenv, right?
