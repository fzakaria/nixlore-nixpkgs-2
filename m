From: "doriath" <doriath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grpc_cli: init at 1.46.6
Date: Tue, 07 Feb 2023 20:39:39 +0000
Message-ID: <212165.rc1099201260@nixpkgs.nixlore.dev>
In-Reply-To: <212165.rc1095378046@nixpkgs.nixlore.dev>
References: <212165@nixpkgs.nixlore.dev> <212165.rc1095378046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212165#discussion_r1099201260
X-GitHub-Login: doriath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/grpc_cli/default.nix b/pkgs/tools/networking/grpc_cli/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "grpc";
> +    repo = "grpc";
> +    rev = "v${version}";
> +    hash = "sha256-m55FKwqlAQ2Ge7y4RMFO4W1onu0NYARWrOygChJMxng=";
> +    fetchSubmodules = true;
> +  };
> +  buildInputs = [ automake cmake autoconf curl numactl ];

Moved automake, cmake and autoconfg to nativeBuildInputs.
