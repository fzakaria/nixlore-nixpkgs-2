From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manpages: Explain nixos-rebuild -I option and how to build manpages
Date: Sun, 11 Dec 2022 09:53:19 +0000
Message-ID: <205311.rc1045203430@nixpkgs.nixlore.dev>
In-Reply-To: <205311.rc1045119987@nixpkgs.nixlore.dev>
References: <205311@nixpkgs.nixlore.dev> <205311.rc1045119987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205311#discussion_r1045203430
X-GitHub-Login: ghost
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

I actually had to look this up and learned something new again: 

 - replace with = active voice
 - replace by = passive voice

Will modify
