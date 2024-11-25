From: "soywod" <soywod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building static-linux-musl binary with clang: gcc_eh library not found
Date: Mon, 25 Nov 2024 07:16:34 +0000
Message-ID: <177129.c2497046507@nixpkgs.nixlore.dev>
In-Reply-To: <177129@nixpkgs.nixlore.dev>
References: <177129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177129#issuecomment-2497046507
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hit this as well, while cross-compiling a static Rust package for `x86_64-w64-mingw32`:

```
/nix/store/gzr1ys4rd4mfrvlx9pl915q3km7asjaf-x86_64-w64-mingw32-binutils-2.43.1/bin/x86_64-w64-mingw32-ld: cannot find -lgcc_eh: No such file or directory
```

Strangely, I did not encounter the same issue for other platforms, only Windows MinGW 64 bit failed.

@avdv could you explain your work-around?
