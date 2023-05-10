From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minimal-bootstrap.gnumake: init at 4.4.1
Date: Wed, 10 May 2023 14:39:23 +0000
Message-ID: <231019.rc1190012534@nixpkgs.nixlore.dev>
In-Reply-To: <231019.rc1189851431@nixpkgs.nixlore.dev>
References: <231019@nixpkgs.nixlore.dev> <231019.rc1189851431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231019#discussion_r1190012534
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnupatch/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnupatch/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +  SRCS = lib.splitString " " (
> +    "addext.c argmatch.c backupfile.c "
> +    + "basename.c dirname.c "
> +    + "getopt.c getopt1.c inp.c "
> +    + "maketime.c partime.c "
> +    + "patch.c pch.c "
> +    + "quote.c quotearg.c quotesys.c "
> +    + "util.c version.c xmalloc.c");

Yeah shouldn't it? I think other than this we are good to go.
