From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwaku: init at 0.16.0
Date: Mon, 03 Apr 2023 07:24:13 +0000
Message-ID: <193679.rc1155573120@nixpkgs.nixlore.dev>
In-Reply-To: <193679.rc1153356895@nixpkgs.nixlore.dev>
References: <193679@nixpkgs.nixlore.dev> <193679.rc1153356895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193679#discussion_r1155573120
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nwaku/default.nix b/pkgs/tools/security/nwaku/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +  # Options: wakunode1, wakunode2, wakubridge
> +  makeTargets ? [ "wakunode2" ],
> +  # WARNING: CPU optmizations that make binary not portable.
> +  nativeBuild ? false
> +}:
> +
> +assert nim.version == "1.6.12";
> +

No, that is staying there. The Nim compiler version check is necessary to ensure stability.
