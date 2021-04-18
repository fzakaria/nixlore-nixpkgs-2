From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-docs: when to prefer passthru.tests over installCheckPhase
Date: Sun, 18 Apr 2021 07:47:06 +0000
Message-ID: <119731.rc615358291@nixpkgs.nixlore.dev>
In-Reply-To: <119731.rc615281494@nixpkgs.nixlore.dev>
References: <119731@nixpkgs.nixlore.dev> <119731.rc615281494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119731#discussion_r615358291
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -706,6 +706,9 @@ to `~/.gdbinit`. GDB will then be able to find debug information installed via `
> 
>  The installCheck phase checks whether the package was installed correctly by running its test suite against the installed directories. The default `installCheck` calls `make installcheck`.
> 
> +Because this adds overhead to every build, it is usually recommended to add the test to
> +<xref linkend="var-meta-tests"/> instead.

that's a great distinction, updated to make that more clear
