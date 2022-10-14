From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripe-atlas-tools: init at 3.0.2
Date: Fri, 14 Oct 2022 21:29:49 +0000
Message-ID: <187997.rc996171995@nixpkgs.nixlore.dev>
In-Reply-To: <187997.rc996149665@nixpkgs.nixlore.dev>
References: <187997@nixpkgs.nixlore.dev> <187997.rc996149665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187997#discussion_r996171995
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ripe-atlas-tools/default.nix b/pkgs/tools/networking/ripe-atlas-tools/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +    requests
> +    tzlocal
> +    pyyaml
> +    pyopenssl
> +  ];
> +
> +  preBuild = ''
> +    echo "RIPE Atlas Tools [NixOS ${lib.trivial.version}] ${version}" > ripe/atlas/tools/user-agent

Good catch! This should be dropped.
