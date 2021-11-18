From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] nixos/shells-pkgs: added environment.shellPkgs option
Date: Thu, 18 Nov 2021 12:12:53 +0000
Message-ID: <110762.rc752182746@nixpkgs.nixlore.dev>
In-Reply-To: <110762.patch.112c75646f75@nixpkgs.nixlore.dev>
References: <110762@nixpkgs.nixlore.dev> <110762.patch.112c75646f75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110762#discussion_r752182746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/shell.section.md b/doc/languages-frameworks/shell.section.md
> @@ -0,0 +1,13 @@
> +# Shell Packages
> +Many packages provide some shell script that gives extra functionality if `source`d from the shell.
> +Those need to have extra outputs called `${shell}_${phase}` where:
> +* shell refers to the specific shell it needs to be included (either bash, fish or zsh).
> +* phase refers to when the file will be sourced, this can be one of:
> +* * `interactiveShellInit`,if it needs to be included in the interactive shell initialization

```suggestion
* * `interactiveShellInit` if it needs to be included in the interactive shell initialization
```
