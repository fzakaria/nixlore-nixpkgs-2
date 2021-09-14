From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] OpenStack: init several clients
Date: Tue, 14 Sep 2021 23:40:30 +0000
Message-ID: <137838.rc708733216@nixpkgs.nixlore.dev>
In-Reply-To: <137838.patch.7e13a25c8e23@nixpkgs.nixlore.dev>
References: <137838@nixpkgs.nixlore.dev> <137838.patch.7e13a25c8e23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137838#discussion_r708733216
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tempest/default.nix b/pkgs/development/python-modules/tempest/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    pycodestyle
> +  ];
> +
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    mkdir -p bin
> +    export PATH="$PWD/bin:$PATH"

Are those not created under $out? Is upstream nursing those entries in their config files?
