From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Sun, 16 Apr 2023 17:28:59 +0000
Message-ID: <197547.rc1167981171@nixpkgs.nixlore.dev>
In-Reply-To: <197547.rc1165199421@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.rc1165199421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1167981171
X-GitHub-Login: roberth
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

I've split it into multiple sentences and elaborated it more. Would much appreciate another look.
