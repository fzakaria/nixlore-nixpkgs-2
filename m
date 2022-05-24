From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gramps: 5.1.4 -> 5.1.5
Date: Tue, 24 May 2022 17:39:00 +0000
Message-ID: <167234.rc880786909@nixpkgs.nixlore.dev>
In-Reply-To: <167234.patch.16a293e2120b@nixpkgs.nixlore.dev>
References: <167234@nixpkgs.nixlore.dev> <167234.patch.16a293e2120b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167234#discussion_r880786909
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gramps/default.nix b/pkgs/applications/misc/gramps/default.nix
> @@ -1,16 +1,56 @@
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
python3.buildPythonApplication rec {
```
