From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Thu, 13 Apr 2023 08:22:48 +0000
Message-ID: <197547.rc1165178262@nixpkgs.nixlore.dev>
In-Reply-To: <197547.patch.eab660d91e5d@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.patch.eab660d91e5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1165178262
X-GitHub-Login: fricklerhandwerk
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

Would be great if we could refer to those methods more concretely somehow. There surely is section on merging?
