From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add mkdocs-same-dir
Date: Thu, 22 Dec 2022 00:53:45 +0000
Message-ID: <203757.rc1054983915@nixpkgs.nixlore.dev>
In-Reply-To: <203757.patch.b0c0d3d6d3cb@nixpkgs.nixlore.dev>
References: <203757@nixpkgs.nixlore.dev> <203757.patch.b0c0d3d6d3cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203757#discussion_r1054983915
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-same-dir/default.nix b/pkgs/development/python-modules/mkdocs-same-dir/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    mkdocs
> +    poetry
> +  ];
> +
> +  # No tests for python

The comment do not explain why tests are disabled
