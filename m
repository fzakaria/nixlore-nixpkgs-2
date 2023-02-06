From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] circt: init at 1.29.0
Date: Mon, 06 Feb 2023 04:32:32 +0000
Message-ID: <214870.rc1096935327@nixpkgs.nixlore.dev>
In-Reply-To: <214870.patch.64f21e162080@nixpkgs.nixlore.dev>
References: <214870@nixpkgs.nixlore.dev> <214870.patch.64f21e162080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214870#discussion_r1096935327
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/circt/default.nix b/pkgs/development/compilers/circt/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "llvm";
> +    repo = "circt";
> +    rev = "firtool-${version}";
> +    sha256 = "sha256-HsXwh98RZuXvK/KkZ2NAGwWNLxUAQVj+WKzZXd4C4Is=";
> +    fetchSubmodules = true;
> +  };
> +  psutil = python3.withPackages (ps: [ ps.psutil ]);

the naming convention is `pythonEnv`
