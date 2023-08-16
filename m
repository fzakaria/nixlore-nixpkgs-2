From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/parse.nix: replicate cygwin/msvc parsing hack when unparsing
Date: Wed, 16 Aug 2023 15:23:01 +0000
Message-ID: <235229.r1580884331@nixpkgs.nixlore.dev>
In-Reply-To: <235229@nixpkgs.nixlore.dev>
References: <235229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235229#pullrequestreview-1580884331
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'll also add that since I made GNU config support `...-windows-gnu`, this PR in fact does *not* get our parser closer to GNU config:

- This PR normalizes `...-windows-gnu` to `...-mingw32`
- GNU config does not, not normalizing either one to the other.
