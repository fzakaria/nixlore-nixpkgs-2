From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracee: 0.11.0 -> 0.13.0
Date: Wed, 05 Apr 2023 09:42:05 +0000
Message-ID: <220216.c1497206365@nixpkgs.nixlore.dev>
In-Reply-To: <220216@nixpkgs.nixlore.dev>
References: <220216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220216#issuecomment-1497206365
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

arm64 is now supported officially in 0.13.0 so I'll give that a go

```
$ NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix build github:06kellyjac/nixpkgs/tracee#tracee -L --impure

$ ./result/bin/tracee --version
Tracee version "v0.13.0"
```

worked fine on my aarch64 box so I'll add that to the list
