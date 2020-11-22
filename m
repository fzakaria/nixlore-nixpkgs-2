From: "alunduil" <alunduil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot nixos-rebuild switch due to cpio segfault
Date: Sun, 22 Nov 2020 19:46:21 +0000
Message-ID: <102624.c731833863@nixpkgs.nixlore.dev>
In-Reply-To: <102624@nixpkgs.nixlore.dev>
References: <102624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102624#issuecomment-731833863
X-GitHub-Login: alunduil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please disregard my note as more than a me too.  I resolved my situation by doing the following:

1. Boot recent installation media
2. Mount existing system
3. Drop inclusion of the hardened profile
4. nixos-install

Hopefully if someone else ends up where I was this saves them some time.
