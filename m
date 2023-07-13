From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow-lite: 2.5.0 -> 2.13.0, switch build to bazel
Date: Thu, 13 Jul 2023 21:22:39 +0000
Message-ID: <240333.rc1263066008@nixpkgs.nixlore.dev>
In-Reply-To: <240333.patch.a9bef3d296c7@nixpkgs.nixlore.dev>
References: <240333@nixpkgs.nixlore.dev> <240333.patch.a9bef3d296c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240333#discussion_r1263066008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/tensorflow-lite/default.nix b/pkgs/development/libraries/science/math/tensorflow-lite/default.nix
> @@ -1,203 +1,119 @@
> [...]
> -  cpuinfo-src = fetchFromGitHub {
> -    owner = "pytorch";
> -    repo = "cpuinfo";
> -    rev = "5916273f79a21551890fd3d56fc5375a78d1598d";
> -    sha256 = "0q6760xdxsg18acdv8vq3yrq7ksr7wsm8zbyan01zf2khnb6fw4x";
> +  bazelHostConfigName = {
> +    aarch64-linux = "elinux_aarch64";
>    };

```suggestion
  bazelHostConfigName.aarch64-linux = "elinux_aarch64";
```
