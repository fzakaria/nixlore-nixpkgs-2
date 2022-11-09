From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwdata: 0.360 -> 0.363
Date: Wed, 09 Nov 2022 11:56:32 +0000
Message-ID: <197538.rc1017841386@nixpkgs.nixlore.dev>
In-Reply-To: <197538.patch.657dd4e8bf46@nixpkgs.nixlore.dev>
References: <197538@nixpkgs.nixlore.dev> <197538.patch.657dd4e8bf46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197538#discussion_r1017841386
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hwdata/default.nix b/pkgs/os-specific/linux/hwdata/default.nix
> @@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
>    doCheck = false; # this does build machine-specific checks (e.g. enumerates PCI bus)
>  
>    outputHashMode = "recursive";

This was in https://github.com/iblech/nixpkgs/commit/53df81926a769c262d39d36186e0fea28cc8ec6c turned into a FOD and I can't imagine why we need this here. The fetcher is already a FOD and if there are issues with reproducibility then they are only hidden by this.


```suggestion
```
