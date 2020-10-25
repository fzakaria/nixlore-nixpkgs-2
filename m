From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: fix build on darwin
Date: Sun, 25 Oct 2020 02:37:41 +0000
Message-ID: <101441.c716084412@nixpkgs.nixlore.dev>
In-Reply-To: <101441@nixpkgs.nixlore.dev>
References: <101441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101441#issuecomment-716084412
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marsam Does not work with the original PR or your change. 

```
checking whether LDFLAGS is valid... no
configure: error: something wrong with LDFLAGS=""
builder for '/nix/store/9vzh08m75bvh4xyazdj6ch6b3qqnfhra-ruby-2.6.6.drv' failed with exit code 1
cannot build derivation '/nix/store/94lf9wij83nhz7xrz41m8hrnfkh4h10c-ruby-2.6.6.drv': 1 dependencies couldn't be built
error: build of '/nix/store/94lf9wij83nhz7xrz41m8hrnfkh4h10c-ruby-2.6.6.drv' failed
```

https://github.com/NixOS/nixpkgs/issues/101330#issuecomment-715901600 works for me.
