From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adaptivemm: init at unstable-20230116
Date: Wed, 12 Apr 2023 02:01:05 +0000
Message-ID: <225782.rc1163486672@nixpkgs.nixlore.dev>
In-Reply-To: <225782.patch.6c3d98dd0e1e@nixpkgs.nixlore.dev>
References: <225782@nixpkgs.nixlore.dev> <225782.patch.6c3d98dd0e1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225782#discussion_r1163486672
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/adaptivemm/default.nix b/pkgs/os-specific/linux/adaptivemm/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +let
> +  pname = "adaptivemm";
> +  version = "unstable-20230116";
> +in stdenv.mkDerivation {

```suggestion
let
  pname = "adaptivemm";
  version = "unstable-2023-01-16";
in stdenv.mkDerivation {
```
And no reason to use let here.
