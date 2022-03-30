From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glslViewer: 1.6.8 -> 2.0.5
Date: Wed, 30 Mar 2022 01:23:19 +0000
Message-ID: <164489.rc838031138@nixpkgs.nixlore.dev>
In-Reply-To: <164489.patch.9df2d7a140bb@nixpkgs.nixlore.dev>
References: <164489@nixpkgs.nixlore.dev> <164489.patch.9df2d7a140bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164489#discussion_r838031138
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/glslviewer/default.nix b/pkgs/development/tools/glslviewer/default.nix
> @@ -1,53 +1,41 @@
> [...]
>    src = fetchFromGitHub {
> -    owner = "patriciogonzalezvivo";
> -    repo = "glslViewer";
> -    rev = version;
> -    sha256 = "0v7x93b61ama0gmzlx1zc56jgi7bvzsfvbkfl82xzwf2h5g1zni7";
> +      owner = "patriciogonzalezvivo";
> +      repo = "glslViewer";
> +      fetchSubmodules = true;

```suggestion
```
Everything is packages in nixpkgs.
