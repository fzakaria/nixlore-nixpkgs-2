From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patchRcPath hooks: init and apply to package `root`
Date: Wed, 12 Oct 2022 07:13:21 +0000
Message-ID: <195359.rc993077415@nixpkgs.nixlore.dev>
In-Reply-To: <195359.r1138554320@nixpkgs.nixlore.dev>
References: <195359@nixpkgs.nixlore.dev> <195359.r1138554320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195359#discussion_r993077415
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/patch-activation-hooks.section.md b/doc/hooks/patch-activation-hooks.section.md
> @@ -0,0 +1,51 @@
> +
> +# `patchActivationBash`, `patchActivationCsh`, `patchActivationFish`, `patchActivationPosix` {#sec-patchActivationHooks}
> +
> +These hooks provide utilities to patch
> +shell scripts meant to be sourced (e.g. the "activate" scripts).

Sourced where, by whom? I think this needs a more precise description of context. Please check if this is called "activate" scripts everywhere, use the canonical name, and link to the respective section in the docs. Isn't this primarily about build hooks?

```suggestion
# `patchActivation` hooks {#sec-patchActivationHooks}

These hooks provide utilities to patch shell scripts meant to be sourced (e.g. the "activate" scripts):
```

This should be followed by the list of hooks.
