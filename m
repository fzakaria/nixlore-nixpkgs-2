From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Fri, 07 Oct 2022 20:03:21 +0000
Message-ID: <172736.rc990463163@nixpkgs.nixlore.dev>
In-Reply-To: <172736.rc988748021@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev> <172736.rc988748021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#discussion_r990463163
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/dockertools.section.md b/doc/builders/images/dockertools.section.md
> @@ -394,3 +394,137 @@ buildImage {
> [...]
> +    unpacking sources
> +    unpacking source archive /nix/store/8nqv6kshb3vs5q5bs2k600xpj5bkavkc-hello-2.12.tar.gz
> +    ...
> +    patching script interpreter paths in /nix/store/z5wwy5nagzy15gag42vv61c2agdpz2f2-hello-2.12
> +    checking for references to /build/ in /nix/store/z5wwy5nagzy15gag42vv61c2agdpz2f2-hello-2.12...
> +
> +Check the build result:
> +```console

I didn't think about this a lot, but a small part of my brain said to not put what is not needed, and there's no spacing needed here. Contrary to text paragraphs where you do need an extra newline. But I really don't care, I might as well add another newline for consistency :)
