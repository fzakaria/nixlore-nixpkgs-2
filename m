From: "vy-let" <vy-let@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Swift to 5.3
Date: Sat, 17 Oct 2020 23:10:48 +0000
Message-ID: <97859.c711091908@nixpkgs.nixlore.dev>
In-Reply-To: <97859@nixpkgs.nixlore.dev>
References: <97859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97859#issuecomment-711091908
X-GitHub-Login: vy-let
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been able to poke at this on and off, and I do have Swift 5.3 building successfully. This branch has the needed changes: https://github.com/vy-let/nixpkgs/tree/swift-5-3

However, there are still issues with swift not finding the right symbols at build time.

```
/home/vy-let/Projects/foo: error: manifest parse error(s):
/run/user/1000/TemporaryDirectory.MNqN01/foo-manifest: symbol lookup error: /nix/store/bdf8iipzya03h2amgfncqpclf6bmy3a1-glibc-2.32/lib/libc.so.6: undefined symbol: _dl_fatal_printf, version GLIBC_PRIVATE
```

Unfortunately, I don't think I have the time (or expertise) to make this work, so I'd really appreciate it if someone else could pick this issue up :sweat:
