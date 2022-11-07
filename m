From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patchRcPath hooks: init and apply to package `root`
Date: Mon, 07 Nov 2022 21:44:07 +0000
Message-ID: <195359.rc1015928785@nixpkgs.nixlore.dev>
In-Reply-To: <195359.rc1014314666@nixpkgs.nixlore.dev>
References: <195359@nixpkgs.nixlore.dev> <195359.rc1014314666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195359#discussion_r1015928785
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/patch-activation-hooks.section.md b/doc/hooks/patch-activation-hooks.section.md
> @@ -0,0 +1,49 @@
> +
> +# `patchActivation` hooks {#sec-patchActivationHooks}
> +
> +These hooks provide shell-specific utilities (with the same name as the hook) to patch shell scripts meant to be sourced by software users.
> +
> +The typical usage is to patch the "activation scripts" inside `$out/bin`;

Added.
