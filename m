From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Describe list arguments to submodule
Date: Thu, 03 Nov 2022 10:53:19 +0000
Message-ID: <199281.rc1012748719@nixpkgs.nixlore.dev>
In-Reply-To: <199281.patch.11f728668f5a@nixpkgs.nixlore.dev>
References: <199281@nixpkgs.nixlore.dev> <199281.patch.11f728668f5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199281#discussion_r1012748719
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -197,14 +197,14 @@ merging is handled.
> [...]
> +`types.submodule` *`module`*
> +
> +:   A nested module evaluation, containing its own set of options.
> +    `module` can either be a single module (in the form of an attribute
> +    set, a function, or a path), or as a list of modules (which then
> +    gets processed just like a list assigned to `imports`). Submodules can be
> +    used in composed types to create modular options. This type is
> +    equivalent to

The equivalence is an intrinsic property of submodules whereas the preceding sentence is about usage. Could you flip those around?
