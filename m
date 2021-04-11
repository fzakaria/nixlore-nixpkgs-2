From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] geckodriver: 0.26.0 -> 0.29.1
Date: Sun, 11 Apr 2021 18:39:41 +0000
Message-ID: <119164.c817353199@nixpkgs.nixlore.dev>
In-Reply-To: <119164@nixpkgs.nixlore.dev>
References: <119164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119164#issuecomment-817353199
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also see that hash mismatch, with the same output as CI. Maybe try regenerate it locally to see if that reproduces it?

```sh
nix-store --delete /nix/store/gjzq1djpxxvl0l737cshglpkkl3af48i-geckodriver-0.29.1-vendor.tar.gz
nix-build -A geckodriver
```
