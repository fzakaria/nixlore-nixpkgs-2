From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Tue, 04 Oct 2022 15:27:27 +0000
Message-ID: <172736.rc987030176@nixpkgs.nixlore.dev>
In-Reply-To: <172736.patch.8ec0837a72b5@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev> <172736.patch.8ec0837a72b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#discussion_r987030176
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/dockertools.section.md b/doc/builders/images/dockertools.section.md
> @@ -394,3 +394,114 @@ buildImage {
> [...]
> +The behavior doesn't match nix-shell exactly and this function may not work correctly for e.g. fixed-output derivations, CA derivations, impure derivations and other special types of derivations.
> +:::
> +
> +`drv`
> +
> +: The derivation whose environment this Docker image should be based on.
> +
> +    Adding additional packages to the Docker image is possible by e.g. extending the list of `nativeBuildInputs` of this derivation like

```suggestion
    Adding packages to the Docker image is possible by e.g. extending the list of `nativeBuildInputs` of this derivation like
```
