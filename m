From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Thu, 27 Apr 2023 20:05:19 +0000
Message-ID: <197547.rc1179626795@nixpkgs.nixlore.dev>
In-Reply-To: <197547.patch.eab660d91e5d@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.patch.eab660d91e5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1179626795
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/module-system/module-system.chapter.md b/doc/module-system/module-system.chapter.md
> @@ -0,0 +1,105 @@
> [...]
> +
> +An attribute set of module arguments that can be used in `imports`.
> +
> +This is in contrast to `config._module.args`, which is only available after all `imports` have been resolved.
> +
> +#### `class` {#module-system-lib-evalModules-param-class}
> +
> +If the `class` attribute is set and non-`null`, the module system will reject `imports` with a different `_class` declaration.

```suggestion
If the `class` attribute is set and not `null`, the module system will reject `imports` with a different `_class` declaration.
```

Link to _class? It's a different one it seems, so needs a reference.
