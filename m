From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Support external bootloader backends (RFC-0125)
Date: Mon, 05 Dec 2022 18:35:48 +0000
Message-ID: <172237.c1337913819@nixpkgs.nixlore.dev>
In-Reply-To: <172237@nixpkgs.nixlore.dev>
References: <172237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172237#issuecomment-1337913819
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cleaned up the history a little bit (mostly renaming commits to more accurately describe what area they're touching, i.e. `bootspec` -> `nixos/activation/bootspec` in most cases), completed the TODO in the PR body of packaging the bootspec synthesize tool, and fixed the fact that `$out` being `escapeShellArgs`'d will, of course, not let it expand to the `$out` we expect (switched to `placeholder "out"`, which Nix will handle for us; no need to hack around it).

I am pleased to mark this PR as ready for review :)
