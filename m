From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Sun, 16 Apr 2023 17:30:03 +0000
Message-ID: <197547.rc1167981300@nixpkgs.nixlore.dev>
In-Reply-To: <197547.rc1165202128@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.rc1165202128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1167981300
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/module-system/module-system.chapter.md b/doc/module-system/module-system.chapter.md
> @@ -0,0 +1,69 @@
> [...]
> +
> +The nested set of all option values.
> +
> +#### `type` {#module-system-lib-evalModules-return-value-type}
> +
> +A module system type representing the module set as a submodule, to be extended by configuration from the containing module set.
> +
> +This is also available as the module argument `moduleType`.

Yes, to a module arguments, but those are currently undocumented, and doing that is too many rabbit holes deep for now.
