From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `SDL_mixer` runtime closure pulls in `-dev` packages into games closures
Date: Sun, 18 Sep 2022 10:29:42 +0000
Message-ID: <191770.c1250239012@nixpkgs.nixlore.dev>
In-Reply-To: <191770@nixpkgs.nixlore.dev>
References: <191770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191770#issuecomment-1250239012
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `SDL2_mixer` retains `SDL2`: https://github.com/NixOS/nixpkgs/pull/191779

```
$ nix-store --query --graph $(nix-build -A fheroes2) |& fgrep SDL2 |& fgrep dev
"00s60mih2p1j2pq5cavk5z57ps35p9ji-SDL2-2.0.22-dev" -> "3yqs2i9j7piczkdvh1iaqh0825nvqsl0-SDL2_mixer-2.0.4" [color = "burlywood"];
...
```
