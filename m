From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Wed, 05 Oct 2022 20:24:59 +0000
Message-ID: <172736.rc988322702@nixpkgs.nixlore.dev>
In-Reply-To: <172736.rc987297898@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev> <172736.rc987297898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#discussion_r988322702
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/dockertools.section.md b/doc/builders/images/dockertools.section.md
> @@ -394,3 +394,114 @@ buildImage {
> [...]
> +
> +    *Default:* the `drv`'s name + `"-env"`
> +
> +`tag` _optional_
> +
> +: Tag of the generated image.
> +
> +    *Default:* the resulting image derivation output path's hash

This was also discussed in https://github.com/NixOS/nixpkgs/pull/172736#discussion_r873874868. Notably it's not the store path hash of the resulting image's derivation, but rather some internal `config.json` file.
