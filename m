From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing httpie fails on MacOS Big Sur 11.4
Date: Wed, 21 Jul 2021 14:43:07 +0000
Message-ID: <130929.c884246156@nixpkgs.nixlore.dev>
In-Reply-To: <130929@nixpkgs.nixlore.dev>
References: <130929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130929#issuecomment-884246156
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The true failure is in poetry-core

```
ld: file not found: /usr/lib/system/libcache.dylib for architecture x86_64
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
error: command 'clang' failed with exit status 1
```
