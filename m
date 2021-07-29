From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbpf: 0.1.1 -> 0.4.0
Date: Thu, 29 Jul 2021 09:37:55 +0000
Message-ID: <131863.rc678991964@nixpkgs.nixlore.dev>
In-Reply-To: <131863.patch.15c1d3865c2c@nixpkgs.nixlore.dev>
References: <131863@nixpkgs.nixlore.dev> <131863.patch.15c1d3865c2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131863#discussion_r678991964
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libbpf/default.nix b/pkgs/os-specific/linux/libbpf/default.nix
> @@ -1,36 +1,24 @@
> [...]
> +, stdenv
> +, fetchFromGitHub
> +, pkg-config
> +, libelf
> +, zlib
>  }:
>  
>  with builtins;

I don't think this is even used anywhere.
