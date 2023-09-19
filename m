From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Tue, 19 Sep 2023 08:05:31 +0000
Message-ID: <249464.rc1329733520@nixpkgs.nixlore.dev>
In-Reply-To: <249464.rc1305965116@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev> <249464.rc1305965116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#discussion_r1329733520
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kikit/default.nix b/pkgs/development/python-modules/kikit/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    "kikit"
> +  ];
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    export PATH=$PATH:$out/bin
> +    make test
> +    runHook postCheck

Marking resolved as this is done.
