From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ganeti: init at 3.0.0rc1
Date: Sun, 06 Nov 2022 15:52:35 +0000
Message-ID: <99222.rc1014852880@nixpkgs.nixlore.dev>
In-Reply-To: <99222.patch.a7a401cb2b0c@nixpkgs.nixlore.dev>
References: <99222@nixpkgs.nixlore.dev> <99222.patch.a7a401cb2b0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99222#discussion_r1014852880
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

Y U NO `runHook preCheck` HERE?!
