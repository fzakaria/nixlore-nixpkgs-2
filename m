From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Sat, 29 Jun 2024 07:59:30 +0000
Message-ID: <122608.rc1659653546@nixpkgs.nixlore.dev>
In-Reply-To: <122608.rc1375342785@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev> <122608.rc1375342785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r1659653546
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/flatten-references-graph/default.nix b/pkgs/build-support/flatten-references-graph/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  ];
> +
> +  doCheck = true;
> +
> +  checkPhase = ''
> +    ${helpers.lint}/bin/lint
> +    ${helpers.unittest}/bin/unittest
> +  '';

Ok, happy to disable it
