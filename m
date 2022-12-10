From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manpages: Explain nixos-rebuild -I option and how to build manpages
Date: Sat, 10 Dec 2022 15:34:03 +0000
Message-ID: <205311.rc1045099199@nixpkgs.nixlore.dev>
In-Reply-To: <205311.rc1045097871@nixpkgs.nixlore.dev>
References: <205311@nixpkgs.nixlore.dev> <205311.rc1045097871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205311#discussion_r1045099199
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/contributing-to-this-manual.chapter.md b/nixos/doc/manual/contributing-to-this-manual.chapter.md
> @@ -11,3 +11,27 @@ $ nix-build nixos/release.nix -A manual.x86_64-linux
> [...]
> +```
> +
> +You can then read the man page you edited by running
> +
> +```ShellSession
> +theCommand=nixos-rebuild  # Replace this with the command whose manual you edited
> +man --manpath=result/share/man $theCommand
> +```

This doesn't make it clear *which* command to replace `man`, `nixos-rebuild`, or the entire line. I'll `sed s/this/nixos-rebuild/` though. That should make it more clear
