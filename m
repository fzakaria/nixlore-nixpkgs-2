From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_error:_Package_=E2=80=98libgit2-0.27.10=E2=80=99_is_marked_?= =?utf-8?q?as_insecure,_refusing_to_evaluate?=
Date: Sun, 06 Jun 2021 20:42:12 +0000
Message-ID: <125822.c855459883@nixpkgs.nixlore.dev>
In-Reply-To: <125822@nixpkgs.nixlore.dev>
References: <125822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125822#issuecomment-855459883
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given that `julia_16-bin` currently seems to be the only non-broken julia version, would it make sense to change `pkgs.julia` to alias this version instead?

There was some discussion around this. I tend to agree, but this was above my paygrade.



> That said, `julia_16-bin` is not currently supported on MacOS

I've been trying to remedy this (https://github.com/NixOS/nixpkgs/issues/123394). There's some weirdness where the julia test suite fails in the nix build sandbox on macOS, but not linux.
