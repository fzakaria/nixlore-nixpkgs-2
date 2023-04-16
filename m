From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Sun, 16 Apr 2023 17:08:06 +0000
Message-ID: <197547.rc1167977885@nixpkgs.nixlore.dev>
In-Reply-To: <197547.rc1165106799@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.rc1165106799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1167977885
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/module-system/module-system.chapter.md b/doc/module-system/module-system.chapter.md
> @@ -0,0 +1,69 @@
> [...]
> +
> +## `lib.evalModules` {#module-system-lib-evalModules}
> +
> +Evaluate a set of modules.  The result is a set with the attributes:
> +
> +### Parameters {#module-system-lib-evalModules-parameters}
> +
> +#### `modules` {#module-system-lib-evalModules-param-modules}

Having anchors is more important than the exact look, but in my opinion an `h4` header is already rendered like a definition list; same size font, but not tabular I guess.
