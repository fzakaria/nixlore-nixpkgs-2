From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs-review: add me as maintainer, small nit change
Date: Thu, 29 Jul 2021 13:04:42 +0000
Message-ID: <131950.rc679130978@nixpkgs.nixlore.dev>
In-Reply-To: <131950.patch.58e0f3ee75b3@nixpkgs.nixlore.dev>
References: <131950@nixpkgs.nixlore.dev> <131950.patch.58e0f3ee75b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131950#discussion_r679130978
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nixpkgs-review/default.nix b/pkgs/tools/package-management/nixpkgs-review/default.nix
> @@ -17,7 +17,7 @@ python3.pkgs.buildPythonApplication rec {
>    };
>  
>    makeWrapperArgs = [
> -    "--prefix" "PATH" ":" (lib.makeBinPath [ nixUnstable git ])
> +    "--prefix" "PATH" ":" "${lib.makeBinPath [ nixUnstable git ]"}

```suggestion
    "--prefix" "PATH" ":" "${lib.makeBinPath [ nixUnstable git ]}"
```
