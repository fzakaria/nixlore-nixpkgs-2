From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] esbuild: init at 0.11.12
Date: Wed, 21 Apr 2021 20:49:03 +0000
Message-ID: <120089.rc617866614@nixpkgs.nixlore.dev>
In-Reply-To: <120089.patch.2e5817e0a293@nixpkgs.nixlore.dev>
References: <120089@nixpkgs.nixlore.dev> <120089.patch.2e5817e0a293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120089#discussion_r617866614
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/esbuild/default.nix b/pkgs/development/tools/esbuild/default.nix
> @@ -0,0 +1,26 @@
> +{ buildGoModule, fetchFromGitHub, lib }:
> +
> +let
> +  pname = "esbuild";
> +  version = "0.11.12";
> +
> +in buildGoModule {
> +  inherit pname version;

Could be simplified to:

```suggestion
buildGoModule rec {
  pname = "esbuild";
  version = "0.11.12";
```
