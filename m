From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goawk: 1.23.2 -> 1.23.3
Date: Tue, 13 Jun 2023 09:52:54 +0000
Message-ID: <237220.rc1227857230@nixpkgs.nixlore.dev>
In-Reply-To: <237220.patch.2f7018402716@nixpkgs.nixlore.dev>
References: <237220@nixpkgs.nixlore.dev> <237220.patch.2f7018402716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237220#discussion_r1227857230
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/goawk/default.nix b/pkgs/tools/text/goawk/default.nix
> @@ -1,14 +1,15 @@
>  { buildGoModule, fetchFromGitHub, lib, stdenv, gawk }:
>  
> -buildGoModule rec {
> +let version = "1.23.3";
> +in buildGoModule {
>    pname = "goawk";
> -  version = "1.23.2";
> +  inherit version;

```suggestion
  version = "1.23.3";
```
