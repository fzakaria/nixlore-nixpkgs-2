From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmh: fix static build
Date: Sat, 05 Dec 2020 18:58:20 +0000
Message-ID: <105923.rc536863915@nixpkgs.nixlore.dev>
In-Reply-To: <105923.patch.600212b787be@nixpkgs.nixlore.dev>
References: <105923@nixpkgs.nixlore.dev> <105923.patch.600212b787be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105923#discussion_r536863915
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mmh/default.nix b/pkgs/applications/networking/mailreaders/mmh/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchurl, ncurses, autoreconfHook, flex }:
> +{ stdenv, fetchurl, ncurses, autoreconfHook, flex, lib }:

```suggestion
{ stdenv, fetchurl, ncurses, autoreconfHook, flex }:
```
