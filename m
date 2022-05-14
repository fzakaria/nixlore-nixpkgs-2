From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyvips: 2.1.16 -> 2.2.0
Date: Sat, 14 May 2022 16:31:03 +0000
Message-ID: <172951.c1126771523@nixpkgs.nixlore.dev>
In-Reply-To: <172951@nixpkgs.nixlore.dev>
References: <172951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172951#issuecomment-1126771523
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting https://github.com/libvips/pyvips/issues/79

The build does indeed emit

```
Falling back to ABI mode. Details: pkg-config probably not installed: FileNotFoundError(2, 'No such file or directory')
```

on darwin aarch64. But we _are_ apparently providing it. Odd.
