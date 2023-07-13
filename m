From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow-lite: 2.5.0 -> 2.13.0, switch build to bazel
Date: Thu, 13 Jul 2023 21:22:26 +0000
Message-ID: <240333.rc1263065874@nixpkgs.nixlore.dev>
In-Reply-To: <240333.patch.a9bef3d296c7@nixpkgs.nixlore.dev>
References: <240333@nixpkgs.nixlore.dev> <240333.patch.a9bef3d296c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240333#discussion_r1263065874
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/tensorflow-lite/default.nix b/pkgs/development/libraries/science/math/tensorflow-lite/default.nix
> @@ -1,203 +1,119 @@
> [...]
> +  version = "2.13.0";
>  
>    src = fetchFromGitHub {
>      owner = "tensorflow";
>      repo = "tensorflow";
>      rev = "v${version}";
> -    sha256 = "1jdw2i1rq06zqd6aabh7bbm0avsg4pygnfmd7gviv0blhih9054l";
> +    sha256 = "sha256-Rq5pAVmxlWBVnph20fkAwbfy+iuBNlfFy14poDPd5h0=";

```suggestion
    hash = "sha256-Rq5pAVmxlWBVnph20fkAwbfy+iuBNlfFy14poDPd5h0=";
```
