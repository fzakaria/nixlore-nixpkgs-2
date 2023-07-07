From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Fri, 07 Jul 2023 00:20:37 +0000
Message-ID: <241741.rc1255056129@nixpkgs.nixlore.dev>
In-Reply-To: <241741.patch.27f970771e29@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev> <241741.patch.27f970771e29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1255056129
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/river/default.nix b/pkgs/applications/window-managers/river/default.nix
> @@ -18,10 +17,11 @@
> [...]
>  }:
>  
> -stdenv.mkDerivation rec {
> +zig.buildZigPackage rec {
>    pname = "river";
>    version = "0.2.4";
>  
> +

this seems unnecessary
```suggestion
```
