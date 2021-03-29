From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chipsec: 1.5.1 -> 1.6.1
Date: Mon, 29 Mar 2021 15:32:04 +0000
Message-ID: <117624.rc603395294@nixpkgs.nixlore.dev>
In-Reply-To: <117624.rc602952355@nixpkgs.nixlore.dev>
References: <117624@nixpkgs.nixlore.dev> <117624.rc602952355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117624#discussion_r603395294
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/chipsec/default.nix b/pkgs/tools/security/chipsec/default.nix
> @@ -1,29 +1,40 @@
> [...]
> +, kernel ? null
> +, libelf
> +, nasm
> +, python3
> +, withDriver ? false
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {

python3Packages is an alias to python3.pkgs.
