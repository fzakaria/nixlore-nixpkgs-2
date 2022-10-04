From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Tue, 04 Oct 2022 20:27:50 +0000
Message-ID: <172736.rc987301089@nixpkgs.nixlore.dev>
In-Reply-To: <172736.patch.8ec0837a72b5@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev> <172736.patch.8ec0837a72b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#discussion_r987301089
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/dockertools.section.md b/doc/builders/images/dockertools.section.md
> @@ -394,3 +394,114 @@ buildImage {
> [...]
> +
> +: The path to the bash binary to use as the shell. This shell is started when running the image
> +
> +    *Default:* `pkgs.bashInteractive + "/bin/bash"`
> +
> +`command` _optional_
> +
> +: Run this command in the environment of the derivation, in an interactive shell. See `--command` in `man nix-shell`

Why don't we link to the Nix manual here?

```suggestion
: Run this command in the environment of the derivation, in an interactive shell. See `--command` in `man nix-shell`.
```
