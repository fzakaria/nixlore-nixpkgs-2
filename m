From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] consul: 1.10.3 -> 1.10.10
Date: Sat, 14 May 2022 20:16:58 +0000
Message-ID: <172618.c1126805179@nixpkgs.nixlore.dev>
In-Reply-To: <172618@nixpkgs.nixlore.dev>
References: <172618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172618#issuecomment-1126805179
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests pass on all but `aarch64-darwin` where I'm not sure if it's supposed to build; build error is 

https://logs.nix.ci/?key=nixos/nixpkgs.172618&attempt_id=a9f2750c-f22e-4857-aef0-4389ca51f95a

```
vendor/github.com/shirou/gopsutil/v3/cpu/cpu_darwin_cgo.go:13:5: error: 'TARGET_OS_MAC' is not defined, evaluates to 0 [-Werror,-Wundef-prefix=TARGET_OS_]
#if TARGET_OS_MAC
    ^
1 error generated.
```

Merging for security update.
