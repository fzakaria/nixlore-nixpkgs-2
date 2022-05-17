From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: start deprecating non-list configureFlags
Date: Tue, 17 May 2022 01:42:11 +0000
Message-ID: <173172.rc874284483@nixpkgs.nixlore.dev>
In-Reply-To: <173172.rc874211756@nixpkgs.nixlore.dev>
References: <173172@nixpkgs.nixlore.dev> <173172.rc874211756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173172#discussion_r874284483
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -193,6 +193,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  - `security.klogd` was removed.  Logging of kernel messages is handled
>    by systemd since Linux 3.5.
>  
> +- String 'configureFlags' is deprecated and will be removed in release 23.05. Please use a list of strings.
> +

removed them

did it with `git checkout @~3 -- ./nixos/doc/manual/release-notes/rl-2205.section.md` to both the md and xml and then commited and fix'd up the commit. someone may find it useful so im posting it
