From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Mon, 16 May 2022 20:47:43 +0000
Message-ID: <172736.rc874143759@nixpkgs.nixlore.dev>
In-Reply-To: <172736.rc873874868@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev> <172736.rc873874868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#discussion_r874143759
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/dockertools.section.md b/doc/builders/images/dockertools.section.md
> @@ -312,3 +312,108 @@ buildImage {
> [...]
> +
> +    *Default:* the `drv`'s name + `"-env"`
> +
> +`tag` _optional_
> +
> +: Tag of the generated image.
> +
> +    *Default:* the output path's hash

You can still clarify that it's an image derivation hash, not the hash of the derivation argument.
