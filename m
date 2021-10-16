From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] waf: fix cross-compiling by not overriding python in all-packages.nix
Date: Sat, 16 Oct 2021 16:20:44 +0000
Message-ID: <141821.rc730282951@nixpkgs.nixlore.dev>
In-Reply-To: <141821.patch.ad17084b7f16@nixpkgs.nixlore.dev>
References: <141821@nixpkgs.nixlore.dev> <141821.patch.ad17084b7f16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141821#discussion_r730282951
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/waf/default.nix b/pkgs/development/tools/build-managers/waf/default.nix
> @@ -29,6 +32,9 @@ stdenv.mkDerivation rec {
>      install -D waf $out/bin/waf
>    '';
>  
> +  # Avoid regressions to cross-compiling

```suggestion
```
