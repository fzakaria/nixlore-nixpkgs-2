From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: 27.2 -> 28.1
Date: Mon, 11 Apr 2022 03:41:53 +0000
Message-ID: <168076.c1094511748@nixpkgs.nixlore.dev>
In-Reply-To: <168076@nixpkgs.nixlore.dev>
References: <168076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168076#issuecomment-1094511748
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on the update.

> I took a liberty enabling nativecomp by default and deleting (possibly) an unused patch file.

IMHO, `nativecomp` should not be enabled by default. It takes a long time to build itself, and then it uses 100% CPU (in its default configuration) when you install any new packages for native compilation. I've used it for sometime, and other than increasing the temperature of the CPU, I didn't feel much difference in the performance, and so I ended up reverting back to without nativecomp.
