From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] clang-tools: move into llvmPackages
Date: Sun, 04 Dec 2022 22:10:14 +0000
Message-ID: <191698.rc1039038037@nixpkgs.nixlore.dev>
In-Reply-To: <191698@nixpkgs.nixlore.dev>
References: <191698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191698#discussion_r1039038037
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/clang-tools/python.nix b/pkgs/development/tools/clang-tools/python.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +    xorg.lndir
> +  ];
> +
> +  clang_unwrapped_python = clang-unwrapped.python;
> +  pythonInterpreter = python3.interpreter;

That is unused I think
