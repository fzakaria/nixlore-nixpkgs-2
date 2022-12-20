From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rmrl: switch to naturale0 fork
Date: Tue, 20 Dec 2022 15:24:27 +0000
Message-ID: <207011.rc1053440266@nixpkgs.nixlore.dev>
In-Reply-To: <207011.patch.1767af3c053c@nixpkgs.nixlore.dev>
References: <207011@nixpkgs.nixlore.dev> <207011.patch.1767af3c053c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207011#discussion_r1053440266
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rmrl/default.nix b/pkgs/development/python-modules/rmrl/default.nix
> @@ -12,15 +12,17 @@
>  
>  buildPythonPackage rec {
>    pname = "rmrl";
> -  version = "0.2.1";
> +  version = "unstable-11-12-2022";

```suggestion
  version = "unstable-2022-12-11";
```
