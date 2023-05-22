From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minimal-bootstrap: init `gnutar`, `gzip`, `bzip2`
Date: Mon, 22 May 2023 13:42:31 +0000
Message-ID: <233404.rc1200537571@nixpkgs.nixlore.dev>
In-Reply-To: <233404.patch.d8e94638d108@nixpkgs.nixlore.dev>
References: <233404@nixpkgs.nixlore.dev> <233404.patch.d8e94638d108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233404#discussion_r1200537571
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gzip/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/gzip/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  nativeBuildInputs = [
> +    tinycc.compiler
> +    gnumake
> +    gnused
> +    gnugrep
> +  ];
> +
> +  passthru.tests.get-version = result:

since these now take a `result` we need to feed that in for the test now right?
