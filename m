From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.clustershell: Fix tests
Date: Sun, 07 Aug 2022 09:25:20 +0000
Message-ID: <185381.rc939636519@nixpkgs.nixlore.dev>
In-Reply-To: <185381.patch.917a0d2bffaf@nixpkgs.nixlore.dev>
References: <185381@nixpkgs.nixlore.dev> <185381.patch.917a0d2bffaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185381#discussion_r939636519
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clustershell/default.nix b/pkgs/development/python-modules/clustershell/default.nix
> @@ -43,6 +43,30 @@ buildPythonPackage rec {
> [...]
> +  '';
> +
> +  propagatedBuildInputs = [ pyyaml ];
> +
> +  checkInputs = [
> +    bc
> +    coreutils
> +    gnused

```suggestion
```
part of stdenv
