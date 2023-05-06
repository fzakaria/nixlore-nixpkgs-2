From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Sat, 06 May 2023 16:02:59 +0000
Message-ID: <197547.rc1186715420@nixpkgs.nixlore.dev>
In-Reply-To: <197547.rc1179626375@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.rc1179626375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1186715420
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/module-system/module-system.chapter.md b/doc/module-system/module-system.chapter.md
> @@ -0,0 +1,105 @@
> [...]
> +A list of modules. These are merged together to form the final configuration.
> +
> +
> +#### `specialArgs` {#module-system-lib-evalModules-param-specialArgs}
> +
> +An attribute set of module arguments that can be used in `imports`.
> +
> +This is in contrast to `config._module.args`, which is only available after all `imports` have been resolved.

TBD, issue
 - https://github.com/NixOS/nixpkgs/issues/230361
