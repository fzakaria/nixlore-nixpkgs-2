From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: propagate more runtime depends
Date: Sat, 30 Apr 2022 21:23:12 +0000
Message-ID: <171027.c1114056283@nixpkgs.nixlore.dev>
In-Reply-To: <171027@nixpkgs.nixlore.dev>
References: <171027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171027#issuecomment-1114056283
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think it makes a difference here since this is basically a leaf package that nobody will depend on... but how would you feel about implementing this using e.g. a text file in $out/... or something along those lines instead of "abusing" propagatedBuildInputs (which has additional semantics you don't need)? It seems cleaner to me, but tbf that's really nitpicking :)

That's a good point! I added the comment below right into shell wrapper:

```
# Retained runtime dependencies:
# /nix/store/w8djsmpbrin5h91bnmcxycxshf48gdiw-SDL2-2.0.20
# /nix/store/xxyl2va4qlvxkwdmi9m82z79r1wy5akm-alsa-lib-1.2.6.1
# /nix/store/5s5aq8hxqnly42wfwsy4r0s2j8i0kbsx-glew-2.2.0
```
