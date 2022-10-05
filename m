From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Wed, 05 Oct 2022 20:27:34 +0000
Message-ID: <172736.rc988324672@nixpkgs.nixlore.dev>
In-Reply-To: <172736.rc987298640@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev> <172736.rc987298640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#discussion_r988324672
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/dockertools.section.md b/doc/builders/images/dockertools.section.md
> @@ -394,3 +394,114 @@ buildImage {
> [...]
> +
> +: The user/group id to run the container as. This is like a nixbld build user
> +
> +    *Default:* 1000/1000
> +
> +`homeDirectory` _optional_
> +
> +: The home directory of the user

I'm changing it to

> The home directory of the user the container is running as

This also aligns with

> The user/group ID to run the container as
