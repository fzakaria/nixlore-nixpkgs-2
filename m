From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsMusl.intel-gpu-tools: fix build
Date: Sun, 28 May 2023 17:38:51 +0000
Message-ID: <233223.rc1208611202@nixpkgs.nixlore.dev>
In-Reply-To: <233223.patch.09a1f6435a00@nixpkgs.nixlore.dev>
References: <233223@nixpkgs.nixlore.dev> <233223.patch.09a1f6435a00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233223#discussion_r1208611202
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/intel-gpu-tools/default.nix b/pkgs/development/tools/misc/intel-gpu-tools/default.nix
> @@ -52,6 +53,14 @@ stdenv.mkDerivation rec {
>      hash = "sha256-7Z9Y7uUjtjdQbB+xV/fvO18xB18VV7fBZqw1fI7U0jQ=";
>    };
>  
> +  patches = [
> +    # fixes pkgsMusl.intel-gpu-tools

```suggestion
    # fixes pkgsMusl.intel-gpu-tools
    # https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/issues/138
```
