From: "fsagbuya" <fsagbuya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outputcheck: init at 0.4.2
Date: Mon, 18 Sep 2023 06:26:41 +0000
Message-ID: <255738.rc1328287364@nixpkgs.nixlore.dev>
In-Reply-To: <255738.rc1328209117@nixpkgs.nixlore.dev>
References: <255738@nixpkgs.nixlore.dev> <255738.rc1328209117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255738#discussion_r1328287364
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/outputcheck/default.nix b/pkgs/development/python-modules/outputcheck/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    owner = "stp";
> +    repo = "OutputCheck";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-QAlX+dmDKawnEzxtn9TToEmsA9jjzwO04l4bLM3fR/g=";
> +  };
> +
> +  # Fix version number cannot find error
> +  prePatch = ''

Tried to move in preBuild and postPatch but `passthru.test` on aarch64-darwin seems to stall
