From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wine WOW builds don't support 32-bit gstreamer
Date: Mon, 19 Jun 2023 22:38:55 +0000
Message-ID: <132352.c1597843809@nixpkgs.nixlore.dev>
In-Reply-To: <132352@nixpkgs.nixlore.dev>
References: <132352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132352#issuecomment-1597843809
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What game exactly?
I tried running Sonic Mania (which is 32 bit) on a fresh prefix, and it runs fine.

Also, the error:
> GStreamer-WARNING ... : Failed to load plugin ... wrong ELF class: ELFCLASS64
Doesn't necessarily mean that something is wrong, it's possible that it tries to load the 64 bit plugin first, and then successfully loads the 32 bit plugin with no log.

Have you tried on a fresh prefix?
