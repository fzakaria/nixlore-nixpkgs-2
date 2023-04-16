From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Sun, 16 Apr 2023 17:10:55 +0000
Message-ID: <197547.rc1167978310@nixpkgs.nixlore.dev>
In-Reply-To: <197547.rc1165180971@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.rc1165180971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1167978310
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/module-system/module-system.chapter.md b/doc/module-system/module-system.chapter.md
> @@ -0,0 +1,69 @@
> [...]
> +
> +A list of modules. These are merged together using various methods to form the final configuration.
> +
> +#### `specialArgs` {#module-system-lib-evalModules-param-specialArgs}
> +
> +An attribute set of module arguments that can be used in `imports`.
> +
> +This is in contrast to `config._module.args`, which is only available within the module fixpoint, which does not exist before all imports are resolved.

Good point! Rephrased it in terms of what goes before what; no "fixpoint" needed.
