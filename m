From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manpages: Explain nixos-rebuild -I option and how to build manpages
Date: Sat, 10 Dec 2022 18:33:16 +0000
Message-ID: <205311.rc1045119987@nixpkgs.nixlore.dev>
In-Reply-To: <205311.patch.83b917a960d1@nixpkgs.nixlore.dev>
References: <205311@nixpkgs.nixlore.dev> <205311.patch.83b917a960d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205311#discussion_r1045119987
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/contributing-to-this-manual.chapter.md b/nixos/doc/manual/contributing-to-this-manual.chapter.md
> @@ -11,3 +11,25 @@ $ nix-build nixos/release.nix -A manual.x86_64-linux
> [...]
> +
> +You can then read the man page you edited by running
> +
> +```ShellSession
> +$ man --manpath=result/share/man nixos-rebuild # Replace nixos-rebuild with the command whose manual you edited
> +```
> +
> +If you're on a different architecture that's supported by nixOS (check nixos/release.nix) then replace `x86_64-linux` by the architecture.

```suggestion
If you're on a different architecture that's supported by NixOS (check nixos/release.nix) then replace `x86_64-linux` with the architecture.
```
