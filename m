From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cryptography: Fix CVE-2020-25659
Date: Wed, 28 Oct 2020 17:38:49 +0000
Message-ID: <101929.c718097341@nixpkgs.nixlore.dev>
In-Reply-To: <101929@nixpkgs.nixlore.dev>
References: <101929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101929#issuecomment-718097341
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems the patch doesn't apply nicely:

```
Hunk #1 succeeded at 6 (offset -1 lines).
patching file src/cryptography/hazmat/backends/openssl/rsa.py
Hunk #1 FAILED at 119.
1 out of 1 hunk FAILED -- saving rejects to file src/cryptography/hazmat/backends/openssl/rsa.py.rej
builder for '/nix/store/09lss32w0qz4j41lc6gj1d3pvirh4w5q-python2.7-cryptography-2.9.2.drv' failed with exit code 1
error: build of '/nix/store/09lss32w0qz4j41lc6gj1d3pvirh4w5q-python2.7-cryptography-2.9.2.drv' failed
```
