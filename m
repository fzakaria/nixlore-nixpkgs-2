From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2-uefi-shell: init at 202202
Date: Sun, 05 Jun 2022 20:16:24 +0000
Message-ID: <176312.rc889732514@nixpkgs.nixlore.dev>
In-Reply-To: <176312.patch.3df300574d42@nixpkgs.nixlore.dev>
References: <176312@nixpkgs.nixlore.dev> <176312.patch.3df300574d42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176312#discussion_r889732514
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/edk2-uefi-shell/default.nix b/pkgs/tools/misc/edk2-uefi-shell/default.nix
> @@ -0,0 +1,34 @@
> +{ lib
> +, edk2
> +, util-linux
> +, nasm
> +, python3
> +, ...
> +}:
> +(edk2.mkDerivation "ShellPkg/ShellPkg.dsc" {

```suggestion
}:

(edk2.mkDerivation "ShellPkg/ShellPkg.dsc" {
```
