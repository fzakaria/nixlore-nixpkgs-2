From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Thu, 27 Apr 2023 20:06:15 +0000
Message-ID: <197547.rc1179627481@nixpkgs.nixlore.dev>
In-Reply-To: <197547.patch.eab660d91e5d@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.patch.eab660d91e5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1179627481
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/module-system/module-system.chapter.md b/doc/module-system/module-system.chapter.md
> @@ -0,0 +1,105 @@
> [...]
> +
> +#### `class` {#module-system-lib-evalModules-param-class}
> +
> +If the `class` attribute is set and non-`null`, the module system will reject `imports` with a different `_class` declaration.
> +
> +The `class` value should be a string in lower [camel case](https://en.wikipedia.org/wiki/Camel_case).
> +
> +If applicable, the `class` should match the "prefix" of the attributes used in (experimental) [flakes](https://nixos.org/manual/nix/stable/command-ref/new-cli/nix3-flake.html#description). Some examples are:

```suggestion
If applicable, the `class` should match the "prefix" of the attributes used in [flakes](https://nixos.org/manual/nix/stable/command-ref/new-cli/nix3-flake.html#description) (experimental). Some examples are:
```
