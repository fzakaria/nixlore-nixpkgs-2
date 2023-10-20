From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codebraid: 0.5.0 -> 0.11.0
Date: Fri, 20 Oct 2023 19:23:10 +0000
Message-ID: <257894.rc1367414153@nixpkgs.nixlore.dev>
In-Reply-To: <257894.patch.9079318a9a29@nixpkgs.nixlore.dev>
References: <257894@nixpkgs.nixlore.dev> <257894.patch.9079318a9a29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257894#discussion_r1367414153
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/codebraid/default.nix b/pkgs/tools/misc/codebraid/default.nix
> @@ -2,16 +2,16 @@
>  
>  python3Packages.buildPythonApplication rec {
>    pname = "codebraid";
> -  version = "0.5.0-unstable-2020-08-14";
> +  version = "0.11.0";

```suggestion
  version = "0.11.0";
  pyproject = true;
```
