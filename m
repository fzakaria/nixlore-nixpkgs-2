From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wllvm: 1.2.8 -> 1.2.9
Date: Sun, 21 Feb 2021 18:59:37 +0000
Message-ID: <113937.rc579849816@nixpkgs.nixlore.dev>
In-Reply-To: <113937.patch.196c49c28f7d@nixpkgs.nixlore.dev>
References: <113937@nixpkgs.nixlore.dev> <113937.patch.196c49c28f7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113937#discussion_r579849816
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wllvm/default.nix b/pkgs/development/tools/wllvm/default.nix
> @@ -1,13 +1,13 @@
>  { lib, python3Packages }:
>  
>  python3Packages.buildPythonApplication rec {
> -  version = "1.2.8";
> +  version = "1.2.9";
>    pname = "wllvm";
>    name = "${pname}-${version}";

```suggestion
  pname = "wllvm";
  version = "1.2.9";
```
