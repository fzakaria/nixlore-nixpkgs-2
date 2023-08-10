From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: remove suggestion about the order of arguments
Date: Thu, 10 Aug 2023 17:36:29 +0000
Message-ID: <247424.rc1290469449@nixpkgs.nixlore.dev>
In-Reply-To: <247424@nixpkgs.nixlore.dev>
References: <247424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247424#discussion_r1290469449
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -196,7 +196,23 @@
> [...]
> +  04. fetchers (`fetchurl`, `fetchpatch`, `fetchFromGitHub`);
> +  05. `buildPackages`;
> +  06. all the remaining arguments (i.e. those that don't fit the other items);
> +  07. options (`extraModules`, `disabledProtocols ? [ "tcp"  "udp" ]`);
> +  08. Boolean flags (`enableSDL`);
> +  09. testers (`nixosTests`, `testers`);
> +  10. updaters (`gitUpdater`, `gitUnstableUpdater`);
> +  11. Darwin-related arguments (`darwin`, `Metal`, `IOKit`).

I don't think darwin should be special cased here, this can be merged into `all the remaining arguments`
