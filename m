From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnupg: 2.3.7 -> 2.4.0
Date: Fri, 13 Jan 2023 23:00:16 +0000
Message-ID: <207071.c1382567197@nixpkgs.nixlore.dev>
In-Reply-To: <207071@nixpkgs.nixlore.dev>
References: <207071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207071#issuecomment-1382567197
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for chiming in @colemickens. For what it's worth I greatly appreciate nixpkgs offering newer version, i.e. 2.3 / 2.4 of GnuPG, yet I also see value in providing the Long Term Support (LTS) version, i.e. 2.2, as an even more stable version especially to those who rely on it.

Here's a quick round up of which version of GnuPG is installed in a few different distros, take it with a grain of 🧂

| Distro | GnuPG Version |
|---|---|
|[Alpine 3.17](https://pkgs.alpinelinux.org/packages?name=gnupg&branch=edge&repo=&arch=&maintainer=)| 2.2.41|
|[Ubuntu Kinetic (22.10)](https://packages.ubuntu.com/search?keywords=gnupg&searchon=names&suite=kinetic&section=all) | 2.2.35|
|[Debian 11 (stable)](https://packages.debian.org/search?keywords=gnupg&searchon=names&suite=stable&section=all) | 2.2.27 |
|[Gentoo](https://packages.gentoo.org/packages/app-crypt/gnupg) | 2.2.40|
