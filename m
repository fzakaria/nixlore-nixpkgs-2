From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: Add a NIX_LD_SO_CACHE environment variable to glibc
Date: Fri, 27 Oct 2023 03:21:34 +0000
Message-ID: <248777.c1782226494@nixpkgs.nixlore.dev>
In-Reply-To: <248777@nixpkgs.nixlore.dev>
References: <248777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248777#issuecomment-1782226494
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> "Nix-built in not-a-NixOS runtime"

Nitpick: this should be "Nix-built in FHS runtime".  There are plenty of non-NixOS nixpkgs-based systems out there.  [Spectrum](https://spectrum-os.org) is one.

> P.P.S. @amjoseph-nixpkgs what is your opinion about `nix-ld`? It does, in principle, expose a new variable...

I haven't tried `nix-ld` myself, but it appears to be an example of the approach that I prefer: don't modify the "standard" linker/elf-interpreter; instead provide a modified one that is used if/when necessary.
