From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crosvm: 103.3 -> 104.0
Date: Sun, 14 Aug 2022 11:39:25 +0000
Message-ID: <185981.c1214348476@nixpkgs.nixlore.dev>
In-Reply-To: <185981@nixpkgs.nixlore.dev>
References: <185981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185981#issuecomment-1214348476
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test with:
```
nix run github:astro/microvm.nix#crosvm-example --override-input nixpkgs github:astro/nixpkgs/crosvm
```
