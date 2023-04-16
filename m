From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Sun, 16 Apr 2023 17:12:00 +0000
Message-ID: <197547.rc1167978399@nixpkgs.nixlore.dev>
In-Reply-To: <197547.rc1165186193@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.rc1165186193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1167978399
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/module-system/module-system.chapter.md b/doc/module-system/module-system.chapter.md
> @@ -0,0 +1,69 @@
> [...]
> +
> +#### `specialArgs.class` {#module-system-lib-evalModules-param-specialArgs-class}
> +
> +If the `class` attribute is set in `specialArgs`, the module system will rejected modules with a different `class`.
> +
> +This improves the error message that users will encounter when they import an incompatible module that was designed for a different class of configurations.
> +
> +The `class` value should be in camelcase, and, if applicable, it should match the prefix of the attributes used in (experimental) flakes. Some examples are:

I've put scare quotes around prefix to hint that it's a local, informal definition. An example follows and explains it.
