From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_julia-mono:_0.044_=E2=86=92_0.046?=
Date: Tue, 22 Nov 2022 13:25:42 +0000
Message-ID: <202341.rc1029324229@nixpkgs.nixlore.dev>
In-Reply-To: <202341.patch.e9073ef08128@nixpkgs.nixlore.dev>
References: <202341@nixpkgs.nixlore.dev> <202341.patch.e9073ef08128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202341#discussion_r1029324229
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/julia-mono/default.nix b/pkgs/data/fonts/julia-mono/default.nix
> @@ -1,17 +1,20 @@
> [...]
>  let
> -  version = "0.044";
> +  version = "0.046";
>  
>  in
>  fetchzip {
>    name = "JuliaMono-ttf-${version}";
> +  stripRoot=false;

```suggestion
  pname = "JuliaMono-ttf";
  version = "0.046";

  stripRoot = false;
```
