From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smlnj: 110.95 -> 110.99.3
Date: Fri, 09 Sep 2022 22:46:04 +0000
Message-ID: <190186.rc967525887@nixpkgs.nixlore.dev>
In-Reply-To: <190186.patch.c538c9284b10@nixpkgs.nixlore.dev>
References: <190186@nixpkgs.nixlore.dev> <190186.patch.c538c9284b10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190186#discussion_r967525887
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/smlnj/default.nix b/pkgs/development/compilers/smlnj/default.nix
> @@ -48,7 +48,7 @@ in stdenv.mkDerivation {
>    inherit sources;
>  
>    patchPhase = ''

```suggestion
  postPatch = ''
```
