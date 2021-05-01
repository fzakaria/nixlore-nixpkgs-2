From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ratarmount: init at 0.7.0
Date: Sat, 01 May 2021 17:41:33 +0000
Message-ID: <121412.rc624541203@nixpkgs.nixlore.dev>
In-Reply-To: <121412.patch.f3e2d9223ca8@nixpkgs.nixlore.dev>
References: <121412@nixpkgs.nixlore.dev> <121412.patch.f3e2d9223ca8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121412#discussion_r624541203
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/ratarmount/default.nix b/pkgs/tools/archivers/ratarmount/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +, indexed-zstd
> +, indexed_gzip
> +, indexed_bzip2
> +, fusepy
> +, lzmaffi
> +}:
> +
> +buildPythonPackage rec {

According to the readme, this is meant to also be used as an application.

More information on this can be found [here](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#topythonapplication-function)

```suggestion
buildPythonApplication rec {
```
