From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: llvmPackages_17
Date: Sun, 08 Oct 2023 20:37:13 +0000
Message-ID: <257654.c1752156114@nixpkgs.nixlore.dev>
In-Reply-To: <257654@nixpkgs.nixlore.dev>
References: <257654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257654#issuecomment-1752156114
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @reckenrode I can try things out since my ARM machine is Apple Silicon. I'm mainly focused on Linux on ARM but I can try out the ARM Darwin support and patch if necessary.

aarch64-darwin should be fine. Its SDK is 11.0. The issue with x86_64-darwin is it’s still using the 10.12 SDK by default (see #101229), and work on updating it is in progress. This doesn’t affect #234710, but it’ll be an issue for the Darwin stdenv once LLVM 18 is released next year.
