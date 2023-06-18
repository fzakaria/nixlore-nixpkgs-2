From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruff: 0.0.270 -> 0.0.272; python310Packages.ruff-lsp: 0.0.27 -> 0.0.31
Date: Sun, 18 Jun 2023 15:11:36 +0000
Message-ID: <236860.rc1233323661@nixpkgs.nixlore.dev>
In-Reply-To: <236860.rc1233234231@nixpkgs.nixlore.dev>
References: <236860@nixpkgs.nixlore.dev> <236860.rc1233234231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236860#discussion_r1233323661
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ruff-lsp/default.nix b/pkgs/development/python-modules/ruff-lsp/default.nix
> @@ -42,21 +43,21 @@ buildPythonPackage rec {
>    doCheck = stdenv.isDarwin;
>  
>    nativeCheckInputs = [
> -    unittestCheckHook
> +    pytestCheckHook
>      python-lsp-jsonrpc
>      ruff
> +    unittestCheckHook

good point, I removed it
