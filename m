From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add SerenityOS as target
Date: Sun, 29 Jan 2023 19:35:32 +0000
Message-ID: <186484.r1274201297@nixpkgs.nixlore.dev>
In-Reply-To: <186484@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484#pullrequestreview-1274201297
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've only reviewed the first 1½ commits so far, because it didn't build for me when I tried, either on the second commit, or the head of the PR:

```
checking for references to /build/ in /nix/store/rh54vhdmfpablzzfjmgnhypbfcs8jq50-serenity-bootstrap-toolchain-unstable-2022-08-07...
RPATH of binary /nix/store/rh54vhdmfpablzzfjmgnhypbfcs8jq50-serenity-bootstrap-toolchain-unstable-2022-08-07/x86_64-pc-linux-gnu/i686-pc-serenity/lib/libopcodes-2.38.so contains a forbidden reference to /build/
find: 'standard output': Broken pipe
find: write error
```
