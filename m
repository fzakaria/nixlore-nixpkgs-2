From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs#poetry is broken at nixpkgs-unstable
Date: Sun, 02 Oct 2022 14:25:36 +0000
Message-ID: <193657.c1264656418@nixpkgs.nixlore.dev>
In-Reply-To: <193657@nixpkgs.nixlore.dev>
References: <193657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193657#issuecomment-1264656418
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am able to reproduce this on `master` (in a checkout) using:

```
nix build -f . poetry
```
