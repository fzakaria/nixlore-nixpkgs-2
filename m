From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] release notes: Mention the Nix update in 23.05
Date: Wed, 31 May 2023 11:35:19 +0000
Message-ID: <233975.rc1211567346@nixpkgs.nixlore.dev>
In-Reply-To: <233975.rc1211513394@nixpkgs.nixlore.dev>
References: <233975@nixpkgs.nixlore.dev> <233975.rc1211513394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233975#discussion_r1211567346
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -12,13 +12,16 @@ To upgrade to the latest release, follow the [upgrade chapter](https://nixos.org
>  
>  In addition to numerous new and updated packages, this release has the following highlights:
>  
> +- default Nix: 2.11 -\> 2.13. This includes in particular a [small language change](https://github.com/NixOS/nix/issues/8259) altering the way floats are represented in `builtins.toJSON`.
> +  See the release notes for [2.13](https://nixos.org/manual/nix/stable/release-notes/rl-2.13.html) and [2.14](https://nixos.org/manual/nix/stable/release-notes/rl-2.14.html) for more info.

We went with the unstable manual, but please remember to also update stable when you can.
