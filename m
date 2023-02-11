From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texinfo: 6.8 -> 7.0.2
Date: Sat, 11 Feb 2023 10:58:18 +0000
Message-ID: <215699.c1426698938@nixpkgs.nixlore.dev>
In-Reply-To: <215699@nixpkgs.nixlore.dev>
References: <215699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215699#issuecomment-1426698938
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @trofi I was able to build `texinfoInteractive` using `nix shell nixpkgs-dev#texinfoInteractive`. Which command(s) did you use to build `texinfoInteractive` that failed as you described?

it's an `x86_64-linux` system. Otherwise it should be equivalent to your's. I did it as:

```
$ nix build github:NixOS/nixpkgs/pull/215699/merge#texinfoInteractive
...
error: builder for '/nix/store/g8cvcfblamsd2b9cizrlmiv9q0ajxc2c-texinfo-interactive-7.0.2.drv' failed with exit code 2;
```

Maybe it's a locale-dependent failure.
