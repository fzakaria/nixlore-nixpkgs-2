From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.types: Add deferredModule
Date: Tue, 14 Jun 2022 21:17:54 +0000
Message-ID: <163617.rc897330843@nixpkgs.nixlore.dev>
In-Reply-To: <163617.rc897111183@nixpkgs.nixlore.dev>
References: <163617@nixpkgs.nixlore.dev> <163617.rc897111183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163617#discussion_r897330843
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -220,6 +220,26 @@ Value types are types that take a value parameter.
> [...]
> +    of this, deferred modules can only be imported into "other" fixpoints, such
> +    as submodules.
> +
> +    One use case for this type is the type of a "default" module that allow the
> +    user to affect all submodules in an `attrsOf submodule` at once. This is
> +    more convenient and discoverable than expecting the module user to
> +    type-merge with the `attrsOf submodule` option. NixOps uses this type in
> +    `network.defaults`.

I will make sure it's in 2.0, but you're right. It's too soon to mention here.
