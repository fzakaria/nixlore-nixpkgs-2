From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: file 'REPEAT' was not found in the Nix search path
Date: Sun, 03 Apr 2022 12:37:07 +0000
Message-ID: <163374.c1086859533@nixpkgs.nixlore.dev>
In-Reply-To: <163374@nixpkgs.nixlore.dev>
References: <163374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163374#issuecomment-1086859533
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [repl has used this notation](https://github.com/NixOS/nix/blob/ffe155abd36366a870482625543f9bf924a58281/src/nix/repl.cc#L804) already prior to this patch which is not part of any Nix release nor applied as a patch in nixpkgs.
