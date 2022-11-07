From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patchRcPath hooks: init and apply to package `root`
Date: Mon, 07 Nov 2022 20:23:54 +0000
Message-ID: <195359.rc1015864091@nixpkgs.nixlore.dev>
In-Reply-To: <195359.rc1014314666@nixpkgs.nixlore.dev>
References: <195359@nixpkgs.nixlore.dev> <195359.rc1014314666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195359#discussion_r1015864091
X-GitHub-Login: fricklerhandwerk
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

Agreed that "wrapper" brings in a context that does not apply here.

`patchRcPath` is good, because it's technically correct and concise. It would be really valuable to add a brief note in the manual section (and link to the source) explaining what `rc` means here, otherwise the name will be unhelpful to everyone except the most greybearded Unixoids.

For example: https://kb.iu.edu/d/abnd via https://unix.stackexchange.com/questions/111611/what-does-the-rc-stand-for-in-etc-rc-d
