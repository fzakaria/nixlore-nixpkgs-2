From: "fingolfin" <fingolfin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gap: 4.11.1 -> 4.12.1
Date: Fri, 28 Oct 2022 20:32:14 +0000
Message-ID: <192548.rc1008450640@nixpkgs.nixlore.dev>
In-Reply-To: <192548@nixpkgs.nixlore.dev>
References: <192548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192548#discussion_r1008450640
X-GitHub-Login: fingolfin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/sagelib.nix b/pkgs/applications/science/math/sage/sagelib.nix
> @@ -203,6 +203,7 @@ buildPythonPackage rec {
>      done
>  
>      cd src
> +    export CPPFLAGS+=" -DUSE_GASMAN=1"

```suggestion
```
