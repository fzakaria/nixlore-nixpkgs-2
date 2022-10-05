From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Wed, 05 Oct 2022 22:59:40 +0000
Message-ID: <172736.rc988419017@nixpkgs.nixlore.dev>
In-Reply-To: <172736.rc987299100@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev> <172736.rc987299100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#discussion_r988419017
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/dockertools.section.md b/doc/builders/images/dockertools.section.md
> @@ -394,3 +394,114 @@ buildImage {
> [...]
> +
> +: The home directory of the user
> +
> +    *Default:* `/build`
> +
> +`shell` _optional_
> +
> +: The path to the bash binary to use as the shell. This shell is started when running the image

Updated the suggestion.
