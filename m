From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Sat, 06 May 2023 16:16:53 +0000
Message-ID: <197547.rc1186716861@nixpkgs.nixlore.dev>
In-Reply-To: <197547.rc1179628790@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.rc1179628790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1186716861
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/module-system/module-system.chapter.md b/doc/module-system/module-system.chapter.md
> @@ -0,0 +1,105 @@
> [...]
> +
> +
> +#### `extendModules` {#module-system-lib-evalModules-return-value-extendModules}
> +
> +A function similar to `evalModules` but building on top of the already passed [`modules`](#module-system-lib-evalModules-param-modules). Its arguments, `modules` and `specialArgs` are added to the existing values.
> +
> +You can think of the current, actual `evalModules` invocation as the prototype, and the return value of `extendModules` as the instance.
> +

It makes sense in the context of prototype inheritance, so I've added "If you're familiar with prototype inheritance,".
