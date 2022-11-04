From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patchRcPath hooks: init and apply to package `root`
Date: Fri, 04 Nov 2022 17:58:37 +0000
Message-ID: <195359.rc1014317671@nixpkgs.nixlore.dev>
In-Reply-To: <195359@nixpkgs.nixlore.dev>
References: <195359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195359#discussion_r1014317671
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/patch-activation-hooks.section.md b/doc/hooks/patch-activation-hooks.section.md
> @@ -0,0 +1,49 @@
> [...]
> +
> +For each supported shell, it modifies the script with a `PATH` prefix that is later removed when the script ends.
> +It allows nested patching, which guarantees that a patched script may source another patched script.
> +
> +Syntax to apply the utility to a script:
> +
> +```sh
> +patchActivation<Shellname> <file> <PATH-prefix>

```suggestion
patchActivation<shell> <file> <PATH-prefix>
```
