From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aegisub: add support for aarch64-linux
Date: Sat, 08 Jan 2022 15:05:54 +0000
Message-ID: <153925.c1008018914@nixpkgs.nixlore.dev>
In-Reply-To: <153925@nixpkgs.nixlore.dev>
References: <153925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153925#issuecomment-1008018914
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to me that luajit has become a hard dependency in the upstream versions (that saying, Aegisub uses its FFI library). When using luajit on aarch64-linux, Aegisub crashes on startup with the following error:

```
terminate called without an active exception
[2]   IOT instruction (core dumped)  result/bin/aegisub
```

[This](https://gist.github.com/wegank/4499dce41162878bab18a0f5a41a5cb5) is the derivation file that I'm using. Not sure if it will work on x86_64-linux.
