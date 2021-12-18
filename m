From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: minimize mentions of nix-env -i without -A in nixpkgs manual
Date: Sat, 18 Dec 2021 20:48:15 +0000
Message-ID: <145103.rc771863854@nixpkgs.nixlore.dev>
In-Reply-To: <145103.rc771843120@nixpkgs.nixlore.dev>
References: <145103@nixpkgs.nixlore.dev> <145103.rc771843120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145103#discussion_r771863854
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/octave.section.md b/doc/languages-frameworks/octave.section.md
> @@ -24,18 +24,10 @@ You can test building an Octave package as follows:
> [...]
> -```
> -
> -Although, you can also install it using the attribute name:
> +To install it with `nix-env`, run this command from the root of the repository:
>  
>  ```ShellSession
> -$ nix-env -i -A octavePackages.symbolic
> +$ nix-env -iA octavePackages.symbolic

fixed
