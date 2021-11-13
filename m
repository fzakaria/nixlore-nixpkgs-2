From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wandb: init at 0.12.7
Date: Sat, 13 Nov 2021 00:19:08 +0000
Message-ID: <138474.rc748651577@nixpkgs.nixlore.dev>
In-Reply-To: <138474.rc746918200@nixpkgs.nixlore.dev>
References: <138474@nixpkgs.nixlore.dev> <138474.rc746918200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138474#discussion_r748651577
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yaspin/default.nix b/pkgs/development/python-modules/yaspin/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "yaspin";
> +  version = "2.1.0";
> +  format = "wheel";
> +
> +  # It's not straightforward to build from source since they don't include a
> +  # setup.py file. The whole thing is built with poetry but adding poetry-core
> +  # to nativeBuildInputs doesn't work.

Thanks for the pointer! Switched to building from source in https://github.com/NixOS/nixpkgs/pull/138474/commits/ace04c804e08ea402d0146b4f81d3fa94593e1e0
