From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vcpkg: init at 2023.10.19
Date: Sat, 26 Aug 2023 20:42:11 +0000
Message-ID: <251465.rc1306563563@nixpkgs.nixlore.dev>
In-Reply-To: <251465.r1597043562@nixpkgs.nixlore.dev>
References: <251465@nixpkgs.nixlore.dev> <251465.r1597043562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251465#discussion_r1306563563
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vcpkg/default.nix b/pkgs/development/tools/vcpkg/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +, makeWrapper
> +, stdenv
> +, jq
> +, runtimeShell
> +, lib
> +, vcpkg-tool
> +}:
> +stdenv.mkDerivation rec {

```suggestion

stdenv.mkDerivation (finalAttrs: {
```
