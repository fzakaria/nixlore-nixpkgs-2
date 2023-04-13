From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Thu, 13 Apr 2023 08:28:23 +0000
Message-ID: <197547.rc1165186193@nixpkgs.nixlore.dev>
In-Reply-To: <197547.patch.eab660d91e5d@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.patch.eab660d91e5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1165186193
X-GitHub-Login: fricklerhandwerk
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

```suggestion
The `class` value should be in camelcase.

If applicable, it should match the prefix of the attributes used in flakes (experimental). Examples:
```

I'm not sure what you mean by prefix though. Is it the attrset name containing the actual module?

Please link to a sensible definition of camel case. Also link to flakes, otherwise this will be another instance where people will be left wondering what those damn flakes are even supposed to be.
