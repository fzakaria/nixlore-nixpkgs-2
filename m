From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/install-tools: Add manpages to packages instead of seperating them
Date: Mon, 14 Aug 2023 21:28:24 +0000
Message-ID: <248701.rc1293986817@nixpkgs.nixlore.dev>
In-Reply-To: <248701.patch.307da96e176c@nixpkgs.nixlore.dev>
References: <248701@nixpkgs.nixlore.dev> <248701.patch.307da96e176c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248701#discussion_r1293986817
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/contributing-to-this-manual.chapter.md b/nixos/doc/manual/contributing-to-this-manual.chapter.md
> @@ -6,31 +6,104 @@ You can quickly check your edits with the following:
> [...]
> +$ man --local-file result/share/man/man5/configuration.nix.5
> +```
> +
> +If you're on a different architecture that's supported by NixOS (check file `nixos/release.nix` on Nixpkgs' repository) then replace `x86_64-linux` with the architecture. `nix-build` will complain otherwise, but should also tell you which architecture you have + the supported ones.
> +
> +## Contributing to `nixos-*` tools' manpages {#sec-contributing-nixos-tools}
> +
> +The manual pages for the tools available in the installation image can be found in Nixpkgs' by running (e.g for `nixos-rebuild`):

```suggestion
The manual pages for the tools available in the installation image can be found in Nixpkgs by running (e.g for `nixos-rebuild`):
```
