From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Thu, 06 Oct 2022 09:42:33 +0000
Message-ID: <172736.rc988821371@nixpkgs.nixlore.dev>
In-Reply-To: <172736.rc988748021@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev> <172736.rc988748021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#discussion_r988821371
X-GitHub-Login: fricklerhandwerk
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

I also use small screens most of the time, but the solution should be to have *less information*.
