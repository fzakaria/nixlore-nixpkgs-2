From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcd: init at 0.15.2
Date: Sat, 07 Oct 2023 20:50:18 +0000
Message-ID: <259612.rc1349572974@nixpkgs.nixlore.dev>
In-Reply-To: <259612.patch.8f68d9c95d11@nixpkgs.nixlore.dev>
References: <259612@nixpkgs.nixlore.dev> <259612.patch.8f68d9c95d11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259612#discussion_r1349572974
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/dcd/default.nix b/pkgs/development/tools/language-servers/dcd/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +      rev = "v1.0.4";
> +      hash = "sha256-MU0JtyzxD4vI3cp0HIHhtJ3TtHh3saGSbNdRMRQMa68=";
> +    })
> +  ];
> +
> +  patches = [ ./makefile.diff ];
> +
> +  sourceRoot = ".";

It'd be more idiomatic to run the build in dcd than having make cd into it.
