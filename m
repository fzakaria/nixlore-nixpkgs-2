From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Thu, 12 May 2022 19:59:53 +0000
Message-ID: <172736.rc871762428@nixpkgs.nixlore.dev>
In-Reply-To: <172736.patch.8ec0837a72b5@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev> <172736.patch.8ec0837a72b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#discussion_r871762428
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/dockertools.section.md b/doc/builders/images/dockertools.section.md
> @@ -312,3 +312,108 @@ buildImage {
> [...]
> +The behavior doesn't match nix-shell exactly and this function may not work correctly for e.g. fixed-output derivations, CA derivations, impure derivations and other special types of derivations.
> +:::
> +
> +`drv`
> +
> +: The derivation whose environment this docker image should be based on.
> +
> +    Adding additional packages to the docker image is possible by e.g. extending the list of `buildInputs` of this derivation like

```suggestion
    Adding additional packages to the Docker image is possible by e.g. extending the list of `buildInputs` of this derivation like
```
