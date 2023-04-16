From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Sun, 16 Apr 2023 17:09:14 +0000
Message-ID: <197547.rc1167978035@nixpkgs.nixlore.dev>
In-Reply-To: <197547.rc1165178262@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.rc1165178262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1167978035
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/module-system/module-system.chapter.md b/doc/module-system/module-system.chapter.md
> @@ -0,0 +1,69 @@
> [...]
> +
> +Evaluate a set of modules.  The result is a set with the attributes:
> +
> +### Parameters {#module-system-lib-evalModules-parameters}
> +
> +#### `modules` {#module-system-lib-evalModules-param-modules}
> +
> +A list of modules. These are merged together using various methods to form the final configuration.

I've removed it, as it contained no information. It should be documented, but that's a rabbit hole for another PR.
