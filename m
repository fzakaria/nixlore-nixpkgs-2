From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix (cross) i686-netbsd
Date: Sun, 06 Jun 2021 01:35:07 +0000
Message-ID: <125234.c855321541@nixpkgs.nixlore.dev>
In-Reply-To: <125234@nixpkgs.nixlore.dev>
References: <125234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125234#issuecomment-855321541
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I either kept or choose to call that the "kernel", but that is wrong an should be changed, it is really about the syscall interface, or more broadly the interface between the userland and the kernel:

 - WSL1 and lxbranded zones use "linux"
 - Wine uses "windows" or similar
 - we ought to have a "browser" one that firefox and chrome can implement for JS and WASM.

I am down to merge this as a stop-gap, but it would be nice to see what the offending bits in binutils and gcc are so we can decide how hard they are to patch.
