From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] samba: fix cross-compilation
Date: Wed, 17 Feb 2021 08:34:26 +0000
Message-ID: <113263.c780394245@nixpkgs.nixlore.dev>
In-Reply-To: <113263@nixpkgs.nixlore.dev>
References: <113263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113263#issuecomment-780394245
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would appreciate it if someone could test this on darwin, as I'm not sure why `netbsd.rpcgen` is needed and if it will conflict with `rpcgen` from `glibc`.

There is no glibc on macOS, so probably not.
cc @SuperSandro2000 for darwin build.
