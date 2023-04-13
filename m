From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Thu, 13 Apr 2023 08:38:58 +0000
Message-ID: <197547.rc1165199421@nixpkgs.nixlore.dev>
In-Reply-To: <197547.patch.eab660d91e5d@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.patch.eab660d91e5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1165199421
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/module-system/module-system.chapter.md b/doc/module-system/module-system.chapter.md
> @@ -0,0 +1,69 @@
> [...]
> +
> +#### `config` {#module-system-lib-evalModules-return-value-config}
> +
> +The nested set of all option values.
> +
> +#### `type` {#module-system-lib-evalModules-return-value-type}
> +
> +A module system type representing the module set as a submodule, to be extended by configuration from the containing module set.

I... don't really understand what that's supposed to mean. Can you provide an example or link to definitions of terms? There seem to be at least three different concepts at play:
1. Types in the module system
2. Submodules
3. Extending one of these
