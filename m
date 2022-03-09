From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox: enable RLBox sandboxing
Date: Wed, 09 Mar 2022 19:19:27 +0000
Message-ID: <163484.c1063272313@nixpkgs.nixlore.dev>
In-Reply-To: <163484@nixpkgs.nixlore.dev>
References: <163484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163484#issuecomment-1063272313
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The simple test program works with clang 11, but then it fails to link later.

```
wasm-ld: error: unable to find library -lc++
wasm-ld: error: unable to find library -lc++abi
```
