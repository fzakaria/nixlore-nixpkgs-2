From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.riscof: init 1.25.2
Date: Sun, 05 Feb 2023 12:02:07 +0000
Message-ID: <213832.rc1096672904@nixpkgs.nixlore.dev>
In-Reply-To: <213832@nixpkgs.nixlore.dev>
References: <213832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213832#discussion_r1096672904
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/riscv-isac/pyelftools-version.patch b/pkgs/development/python-modules/riscv-isac/pyelftools-version.patch
> @@ -0,0 +1,12 @@
> [...]
> +--- a/riscv_isac/requirements.txt
> ++++ b/riscv_isac/requirements.txt
> +@@ -2,7 +2,7 @@ click
> + gitpython
> + ruamel.yaml>=0.16.0
> + pyyaml
> +-pyelftools==0.26
> ++pyelftools

use `pythonRelaxDepsHook`
