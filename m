From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Sat, 26 Nov 2022 08:42:30 +0000
Message-ID: <201859.c1328007322@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1328007322
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be really hard to enforce it exactly.  You need to _run_ build tools on your system (with `nix-shell` even outside sandboxing), and maybe even allow other build tools to have it as runtime dependencies.

EDIT: I won't even start on more specific things like if a package is usable as a static library.
