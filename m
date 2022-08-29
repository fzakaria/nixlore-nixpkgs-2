From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clightning: 0.11.2 -> 0.12.0
Date: Mon, 29 Aug 2022 09:33:03 +0000
Message-ID: <188701.c1230020396@nixpkgs.nixlore.dev>
In-Reply-To: <188701@nixpkgs.nixlore.dev>
References: <188701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188701#issuecomment-1230020396
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The build is broken on Linux, I can reproduce it locally.

do you see the same error locally?

```
error: Unable to update registry `crates-io`
Caused by:
  failed to fetch `https://github.com/rust-lang/crates.io-index`
Caused by:
  network failure seems to have happened
  if a proxy or similar is necessary `net.git-fetch-with-cli` may help here
  https://doc.rust-lang.org/cargo/reference/config.html#netgit-fetch-with-cli
Caused by:
  [6] Couldn't resolve host name (Could not resolve host: github.com); class=Net (12)
make: *** [plugins/Makefile:208: target/debug/examples/cln-plugin-startup] Error 101
make: *** Waiting for unfinished jobs....
error: Unable to update registry `crates-io`
Caused by:
  failed to fetch `https://github.com/rust-lang/crates.io-index`
Caused by:
  network failure seems to have happened
  if a proxy or similar is necessary `net.git-fetch-with-cli` may help here
  https://doc.rust-lang.org/cargo/reference/config.html#netgit-fetch-with-cli
Caused by:
  [6] Couldn't resolve host name (Could not resolve host: github.com); class=Net (12)
make: *** [cln-rpc/Makefile:14: target/debug/examples/cln-rpc-getinfo] Error 101
error: Unable to update registry `crates-io`
Caused by:
  failed to fetch `https://github.com/rust-lang/crates.io-index`
Caused by:
  network failure seems to have happened
  if a proxy or similar is necessary `net.git-fetch-with-cli` may help here
  https://doc.rust-lang.org/cargo/reference/config.html#netgit-fetch-with-cli
Caused by:
  [6] Couldn't resolve host name (Could not resolve host: github.com); class=Net (12)
```
