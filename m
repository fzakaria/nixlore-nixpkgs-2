From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perf: add default d3-flame-graph templates for flamegraph script
Date: Thu, 10 Nov 2022 16:21:46 +0000
Message-ID: <198028.rc1019353441@nixpkgs.nixlore.dev>
In-Reply-To: <198028.patch.677a31c958ed@nixpkgs.nixlore.dev>
References: <198028@nixpkgs.nixlore.dev> <198028.patch.677a31c958ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198028#discussion_r1019353441
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/perf/default.nix b/pkgs/os-specific/linux/kernel/perf/default.nix
> @@ -1,11 +1,58 @@
> [...]
> +, withZstd ? true
> +, zstd
> +, withLibcap ? true
> +, libcap
>  }:
> +let
> +  d3-flame-graph-templates = stdenv.mkDerivation rec {
> +    name = "d3-flame-graph-templates";

```suggestion
    pname = "d3-flame-graph-templates";
```
