From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimalloc: 2.0.2 -> 2.0.5
Date: Sun, 27 Feb 2022 23:52:59 +0000
Message-ID: <162042.c1053728148@nixpkgs.nixlore.dev>
In-Reply-To: <162042@nixpkgs.nixlore.dev>
References: <162042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162042#issuecomment-1053728148
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  patches = [
    (fetchpatch {
      name = "older-macos-fixes.patch";
      url = "https://github.com/microsoft/mimalloc/commit/40e0507a5959ee218f308d33aec212c3ebeef3bb.patch";
      sha256 = "15qx2a3axhhwbfzxdis98b8j14y9cfgca0i484aj2pjpqnm0pb8c";
    })
  ];
```

fixes it for me, macos 10.15.
