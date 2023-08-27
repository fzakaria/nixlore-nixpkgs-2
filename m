From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: don't require AVX2 instructions
Date: Sun, 27 Aug 2023 13:24:38 +0000
Message-ID: <245884.c1694668727@nixpkgs.nixlore.dev>
In-Reply-To: <245884@nixpkgs.nixlore.dev>
References: <245884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245884#issuecomment-1694668727
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's all good.
I'm sorry I have to nitpick a bit more though:
Can you reword the message according to the [contribution guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)?
I would suggest:
```
tiledb: don't require AVX2 instructions

This disables AVX2 support when it is not supported by the `hostPlatform`'s CPU.
The newly added `useAVX2` option allows overriding the default.
```

Edit: And also reuse the commit msg header for the PR title.
