From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: begin work on 256b bootstrap i.e. Trusting Trust
Date: Fri, 05 May 2023 07:36:08 +0000
Message-ID: <227914.rc1185784618@nixpkgs.nixlore.dev>
In-Reply-To: <227914.patch.c5432d1f9649@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev> <227914.patch.c5432d1f9649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914#discussion_r1185784618
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
> @@ -0,0 +1,24 @@
> +{ lib

Regarding the filesystem layout: is this really *Linux-specific*?

I mean obviously that's going to be the first platform supported, but at that point how hard is it to do the same thing on a different kernel?  Surely nothing in here assumes glibc, right?

I guess I should wait to see the finished result, but if you pull it off `pkgs/stdenv/mes` or `pkgs/stdenv/minimal-boot` might be a better place to put it.
