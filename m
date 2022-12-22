From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Thu, 22 Dec 2022 01:54:33 +0000
Message-ID: <201562.rc1055008969@nixpkgs.nixlore.dev>
In-Reply-To: <201562.patch.a0393ca30c4a@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.patch.a0393ca30c4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1055008969
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/osquery/default.nix b/pkgs/tools/system/osquery/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  buildInputs = [
> +    llvmPackages.libunwind
> +  ];
> +  nativeBuildInputs = [
> +    # > Git (>= 2.14.0), CMake (>= 3.21.4), Python 3 are required to build.
> +    # > The rest of the dependencies are downloaded by CMake.
> +    # https://osquery.readthedocs.io/en/latest/development/building/

```suggestion
```
not useful comments, also downloading does *not* work with the sandbox on.
