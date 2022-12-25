From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gawk: 5.1.1 -> 5.2.1
Date: Sun, 25 Dec 2022 18:14:06 +0000
Message-ID: <207478.c1364720480@nixpkgs.nixlore.dev>
In-Reply-To: <207478@nixpkgs.nixlore.dev>
References: <207478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207478#issuecomment-1364720480
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might fail on clang or macos:

```
checking for clang options needed to detect all undeclared functions... cannot detect
configure: error: in `/private/tmp/nix-build-gawk-5.2.1.drv-0/gawk-5.2.1':
configure: error: cannot make clang report undeclared builtins
```

Will have a look.
