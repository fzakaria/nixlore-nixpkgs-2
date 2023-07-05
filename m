From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Wed, 05 Jul 2023 22:36:15 +0000
Message-ID: <241741.rc1253721675@nixpkgs.nixlore.dev>
In-Reply-To: <241741@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1253721675
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/zig-packages/build-zig-package/default.nix b/pkgs/development/zig-packages/build-zig-package/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +, enableParallelBuilding ? true
> +, meta ? { }
> +, ...
> +}@attrs:
> +
> +stdenv.mkDerivation (attrs // {
> +  inherit strictDeps enableParallelBuilding;
> +  depsBuildBuild = [ ] ++ depsBuildBuild;

this is a no-op

```suggestion
```
