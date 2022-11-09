From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patchRcPath hooks: init and apply to package `root`
Date: Wed, 09 Nov 2022 19:35:04 +0000
Message-ID: <195359.rc1018340142@nixpkgs.nixlore.dev>
In-Reply-To: <195359.patch.da31bd56732b@nixpkgs.nixlore.dev>
References: <195359@nixpkgs.nixlore.dev> <195359.patch.da31bd56732b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195359#discussion_r1018340142
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/patch-rc-path-hooks.section.md b/doc/hooks/patch-rc-path-hooks.section.md
> @@ -0,0 +1,50 @@
> +
> +# `patchRcPath` hooks {#sec-patchRcPathHooks}
> +
> +These hooks provide shell-specific utilities (with the same name as the hook) to patch shell scripts meant to be sourced by software users.
> +
> +The typical usage is to patch init / [rc](https://unix.stackexchange.com/questions/3467/what-does-rc-in-bashrc-stand-for) files inside `$out/bin` or `$out/etc`.

```suggestion
The typical usage is to patch initialisation or [rc](https://unix.stackexchange.com/questions/3467/what-does-rc-in-bashrc-stand-for) scripts inside `$out/bin` or `$out/etc`.
```
