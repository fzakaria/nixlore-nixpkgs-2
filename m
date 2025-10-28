From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ganeti: init at 3.0.0rc1
Date: Tue, 28 Oct 2025 17:07:14 +0000
Message-ID: <99222.rc2470369822@nixpkgs.nixlore.dev>
In-Reply-To: <99222.rc1014852880@nixpkgs.nixlore.dev>
References: <99222@nixpkgs.nixlore.dev> <99222.rc1014852880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99222#discussion_r2470369822
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/ganeti/default.nix b/pkgs/applications/virtualization/ganeti/default.nix
> @@ -0,0 +1,160 @@
> [...]
> +    "--sysconfdir=/etc"
> +    "--disable-version-links"
> +  ];
> +
> +  enableParallelBuilding = true;
> +
> +  doCheck = true;
> +  checkPhase = ''

To clarify, I was yelling at myself here. :upside_down_face:
