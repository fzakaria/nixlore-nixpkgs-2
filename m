From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rl-notes/21.11: add python3 default bump entry
Date: Tue, 29 Jun 2021 18:13:23 +0000
Message-ID: <128648.rc660855060@nixpkgs.nixlore.dev>
In-Reply-To: <128648.patch.dcbd96009282@nixpkgs.nixlore.dev>
References: <128648@nixpkgs.nixlore.dev> <128648.patch.dcbd96009282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128648#discussion_r660855060
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
> @@ -90,3 +92,5 @@ In addition to numerous new and upgraded packages, this release has the followin
>    However, if [`services.fail2ban.enable`](options.html#opt-services.fail2ban.enable) is `true`, the `fail2ban` will override the verbosity to `"VERBOSE"`, so that `fail2ban` can observe the failed login attempts from the SSH logs.
>  
>  - Sway: The terminal emulator `rxvt-unicode` is no longer installed by default via `programs.sway.extraPackages`. The current default configuration uses `alacritty` (and soon `foot`) so this is only an issue when using a customized configuration and not installing `rxvt-unicode` explicitly.
> +
> +- python3 now defaults to python 3.9. Python3.9 introduces many deprecation warnings, please look at the [what's new in python 3.9 post](https://docs.python.org/3/whatsnew/3.9.html) for more information.

```suggestion
- `python3` now defaults to Python 3.9. Python 3.9 introduces many deprecation warnings, please look at the [What's New In Python 3.9 post](https://docs.python.org/3/whatsnew/3.9.html) for more information.
```
