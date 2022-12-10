From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manpages: Explain nixos-rebuild -I option and how to build manpages
Date: Sat, 10 Dec 2022 15:20:48 +0000
Message-ID: <205311.rc1045097806@nixpkgs.nixlore.dev>
In-Reply-To: <205311.patch.83b917a960d1@nixpkgs.nixlore.dev>
References: <205311@nixpkgs.nixlore.dev> <205311.patch.83b917a960d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205311#discussion_r1045097806
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/contributing-to-this-manual.chapter.md b/nixos/doc/manual/contributing-to-this-manual.chapter.md
> @@ -11,3 +11,27 @@ $ nix-build nixos/release.nix -A manual.x86_64-linux
> [...]
> +The manpages are written in [DocBook] which is XML.
> +
> +To see what your edits look like:
> +
> +```ShellSession
> +$ cd /path/to/nixpkgs
> +$ nix-build nixos/release.nix -A manpages.x86_64-linux
> +```

````suggestion
```
nix-build nixos/release.nix -A manpages.x86_64-linux
```
````
