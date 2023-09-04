From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mujs: install shared lib
Date: Mon, 04 Sep 2023 10:35:33 +0000
Message-ID: <251104.c1705024785@nixpkgs.nixlore.dev>
In-Reply-To: <251104@nixpkgs.nixlore.dev>
References: <251104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251104#issuecomment-1705024785
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke mpv on Darwin:
```
dyld[33840]: Library not loaded: build/release/libmujs.dylib
  Referenced from: <no uuid> /nix/store/fxr1v4xx776mls1raarkzgngmfssngk7-mpv-0.36.0/bin/mpv
  Reason: tried: 'build/release/libmujs.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OSbuild/release/libmujs.dylib' (no such file), 'build/release/libmujs.dylib' (no such file), '/usr/local/lib/libmujs.dylib' (no such file), '/usr/lib/libmujs.dylib' (no such file, not in dyld cache)
Abort trap: 6
```
What is the reason for this change?
