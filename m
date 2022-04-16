From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gramps: 5.1.4 -> 5.1.5
Date: Sat, 16 Apr 2022 18:11:37 +0000
Message-ID: <167234.rc851656539@nixpkgs.nixlore.dev>
In-Reply-To: <167234.patch.16a293e2120b@nixpkgs.nixlore.dev>
References: <167234@nixpkgs.nixlore.dev> <167234.patch.16a293e2120b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167234#discussion_r851656539
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gramps/default.nix b/pkgs/applications/misc/gramps/default.nix
> @@ -1,16 +1,51 @@
> [...]
> +}:
>  
>  let
>    inherit (pythonPackages) python buildPythonApplication;
> -in buildPythonApplication rec {
> -  version = "5.1.4";
> +in
> +buildPythonApplication rec {

```suggestion
in buildPythonApplication rec {
```
again `nix-fmt` does it like this
