From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwaku: init at 0.16.0
Date: Fri, 14 Apr 2023 19:24:07 +0000
Message-ID: <193679.rc1167207292@nixpkgs.nixlore.dev>
In-Reply-To: <193679.rc1153356895@nixpkgs.nixlore.dev>
References: <193679@nixpkgs.nixlore.dev> <193679.rc1153356895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193679#discussion_r1167207292
X-GitHub-Login: SuperSandro2000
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

This will break when nim is updated and will likely be removed by the next person because of that
