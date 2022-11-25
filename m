From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] roslyn: 3.10.0-1.21102.26 -> 4.2.0
Date: Fri, 25 Nov 2022 16:53:07 +0000
Message-ID: <202765.rc1032603179@nixpkgs.nixlore.dev>
In-Reply-To: <202765.patch.96cc5f97c759@nixpkgs.nixlore.dev>
References: <202765@nixpkgs.nixlore.dev> <202765.patch.96cc5f97c759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202765#discussion_r1032603179
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/roslyn/default.nix b/pkgs/development/compilers/roslyn/default.nix
> @@ -1,90 +1,40 @@
> [...]
> +
> +  nugetDeps = ./extended-deps.nix;
> +
> +  dontDotnetFixup = true;
> +
> +  nativeBuildInputs = [ unzip ];
> +
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
