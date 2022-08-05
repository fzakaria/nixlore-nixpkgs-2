From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dendrite: 0.8.9 -> 0.9.1
Date: Fri, 05 Aug 2022 21:08:34 +0000
Message-ID: <185120.c1206865016@nixpkgs.nixlore.dev>
In-Reply-To: <185120@nixpkgs.nixlore.dev>
References: <185120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185120#issuecomment-1206865016
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build for me on x86_64-linux.

```
[...]
matrix-dendrite> internal/caching/caches.go:26:27: syntax error: unexpected [, expecting semicolon or newline or }
matrix-dendrite> internal/caching/caches.go:39:14: syntax error: unexpected keyable, expecting ]
matrix-dendrite> internal/caching/caches.go:47:2: syntax error: unexpected ~, expecting method or interface name
matrix-dendrite> internal/caching/impl_ristretto.go:75:48: syntax error: unexpected comma, expecting :
matrix-dendrite> internal/caching/impl_ristretto.go:80:13: syntax error: unexpected : at end of statement
matrix-dendrite> internal/caching/impl_ristretto.go:85:4: syntax error: unexpected comma after top level declaration
matrix-dendrite> internal/caching/impl_ristretto.go:139:38: syntax error: unexpected keyable, expecting ]
matrix-dendrite> internal/caching/impl_ristretto.go:143:39: syntax error: unexpected [, expecting comma or )
matrix-dendrite> internal/caching/impl_ristretto.go:148:32: syntax error: unexpected keyable, expecting ]
matrix-dendrite> internal/caching/impl_ristretto.go:155:33: syntax error: unexpected [, expecting comma or )
matrix-dendrite> internal/caching/impl_ristretto.go:155:33: too many errors
matrix-dendrite> note: module requires Go 1.18
[...]
```
