From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwaku: init at 0.16.0
Date: Tue, 14 Mar 2023 11:13:47 +0000
Message-ID: <193679.rc1135383633@nixpkgs.nixlore.dev>
In-Reply-To: <193679.rc1134652605@nixpkgs.nixlore.dev>
References: <193679@nixpkgs.nixlore.dev> <193679.rc1134652605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193679#discussion_r1135383633
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nwaku/default.nix b/pkgs/tools/security/nwaku/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +  patches = [
> +    # Fix import issues: 'handlers.nim:11:27 Error: cannot open file: ../../../../waku/v2/node/waku_node'
> +    (fetchurl {
> +      url = "https://github.com/waku-org/nwaku/commit/0bf8d573a7f85e67c34d21176edfbe9aa893de11.patch";
> +      sha256 = "sha256-gU4bdoezZlqhPAa0ItUB1+CuBHraJWFzwnLwQmDB6Rk=";
> +    })
> +  ];
> +

Ah, good point.
