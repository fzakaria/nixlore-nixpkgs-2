From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nix-kernel: init at 0.1
Date: Sat, 08 Aug 2020 20:29:27 +0000
Message-ID: <94948.rc467501455@nixpkgs.nixlore.dev>
In-Reply-To: <94948.patch.3dd2f86d5287@nixpkgs.nixlore.dev>
References: <94948@nixpkgs.nixlore.dev> <94948.patch.3dd2f86d5287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94948#discussion_r467501455
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nix-kernel/default.nix b/pkgs/development/python-modules/nix-kernel/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, pexpect
> +, notebook
> +, nix
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "nix-kernel";
> +  version = "0.1";

no official releases yet
```suggestion
  version = "unstable-2020-04-26";
```
