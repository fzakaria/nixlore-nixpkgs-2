From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rl-2211: make it clear NixOS isn't a set of packages
Date: Fri, 02 Dec 2022 10:02:59 +0000
Message-ID: <204067.rc1037976828@nixpkgs.nixlore.dev>
In-Reply-To: <204067.patch.11c32f4a71fb@nixpkgs.nixlore.dev>
References: <204067@nixpkgs.nixlore.dev> <204067.patch.11c32f4a71fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204067#discussion_r1037976828
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
> @@ -2,8 +2,8 @@
>    <title>Release 22.11 (“Raccoon”, 2022.11/30)</title>
>    <para>
>      The NixOS release team is happy to announce a new version of NixOS
> -    22.11. NixOS is both a Linux distribution, and a set of packages
> -    usable on other Linux systems and macOS.
> +    22.11. NixOS is a Linux distribution, whose set of packages can be
> +    used on other Linux systems and macOS.

What about making Nixpkgs explicit?
```suggestion
    22.11. NixOS is a Linux distribution based on Nixpkgs.
    Nixpkgs is a package collection which can be also used on other Linux systems and macOS.
```
