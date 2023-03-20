From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim: 1.6.10 -> 1.6.12
Date: Mon, 20 Mar 2023 10:38:23 +0000
Message-ID: <220540.c1475989064@nixpkgs.nixlore.dev>
In-Reply-To: <220540@nixpkgs.nixlore.dev>
References: <220540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220540#issuecomment-1475989064
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, looks like a missing `darwin.Security` depend:

```
ld: framework not found Security
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
```
