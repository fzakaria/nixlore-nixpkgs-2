From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Sat, 29 Jun 2024 08:25:21 +0000
Message-ID: <122608.rc1659663718@nixpkgs.nixlore.dev>
In-Reply-To: <122608.rc1375342785@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev> <122608.rc1375342785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r1659663718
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

Done in https://github.com/adrian-gierakowski/nixpkgs/commit/590b1e1dfe978c41075d0d9759b5f2b6f0d3859d
