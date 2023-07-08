From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Sat, 08 Jul 2023 03:55:49 +0000
Message-ID: <241741.rc1256903311@nixpkgs.nixlore.dev>
In-Reply-To: <241741.patch.c23473b24b84@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev> <241741.patch.c23473b24b84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1256903311
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/colorstorm/default.nix b/pkgs/applications/misc/colorstorm/default.nix
> @@ -0,0 +1,20 @@
> +{ lib, fetchFromGitHub, zig_0_9 }:
> +
> +zig_0_9.buildZigPackage rec {

```suggestion
zig_0_9.buildZigPackage (finalAttrs: {
```
