From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Revive FreeBSD stdenv
Date: Sun, 10 Dec 2023 01:23:25 +0000
Message-ID: <254801.rc1421631867@nixpkgs.nixlore.dev>
In-Reply-To: <254801.patch.d6336fb09f54@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev> <254801.patch.d6336fb09f54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801#discussion_r1421631867
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
> @@ -1,900 +1,68 @@
> [...]
> -    name = "xargs-j";
> -    shell = runtimeShell;
> -    src = ../xargs-j.sh;
> -    dir = "bin";
> -    isExecutable = true;
> -  };
> -
> -  sys = mkDerivation (let

Are you going to restore the kernel package eventually?

I know it did not build before but it would be exciting to fix that some day.
