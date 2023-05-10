From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] houdini: 18.5.596 -> 19.5.569
Date: Wed, 10 May 2023 10:10:02 +0000
Message-ID: <230832.rc1189681984@nixpkgs.nixlore.dev>
In-Reply-To: <230832.patch.af171a550170@nixpkgs.nixlore.dev>
References: <230832@nixpkgs.nixlore.dev> <230832.patch.af171a550170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230832#discussion_r1189681984
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/houdini/default.nix b/pkgs/applications/misc/houdini/default.nix
> @@ -1,22 +1,36 @@
> -{ lib, stdenv, writeScript, callPackage, buildFHSEnv, unwrapped ? callPackage ./runtime.nix {} }:
> -
> +{ lib, stdenv, runCommand, writeScript, callPackage, buildFHSEnv, bubblewrap, unwrapped ? callPackage ./runtime.nix {} }:

```suggestion
{ lib, stdenv, writeScript, callPackage, buildFHSEnv, unwrapped ? callPackage ./runtime.nix {} }:
```
