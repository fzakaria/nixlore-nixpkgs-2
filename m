From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Move `ruff-lsp` and fix its wrapper
Date: Fri, 23 Jun 2023 23:07:47 +0000
Message-ID: <239476.rc1240489638@nixpkgs.nixlore.dev>
In-Reply-To: <239476.patch.89bb97bfe1f1@nixpkgs.nixlore.dev>
References: <239476@nixpkgs.nixlore.dev> <239476.patch.89bb97bfe1f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239476#discussion_r1240489638
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/ruff-lsp/default.nix b/pkgs/development/tools/language-servers/ruff-lsp/default.nix
> @@ -53,6 +53,13 @@ buildPythonPackage rec {
>    makeWrapperArgs = [
>      # prefer ruff from user's PATH, that's usually desired behavior
>      "--suffix PATH : ${lib.makeBinPath [ ruff ]}"
> +
> +    # Stolen from `pkgs.poetry`:
> +    #

```suggestion
```
