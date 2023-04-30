From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwaku: init at 0.16.0
Date: Sun, 30 Apr 2023 00:17:43 +0000
Message-ID: <193679.rc1181144333@nixpkgs.nixlore.dev>
In-Reply-To: <193679.rc1153356895@nixpkgs.nixlore.dev>
References: <193679@nixpkgs.nixlore.dev> <193679.rc1153356895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193679#discussion_r1181144333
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

Is this really necessary? Are nim updates really that unstable? Nixpkgs is a distribution and normally a patch update for a compiler should not break all applications and we would normally apply that to all programs.
