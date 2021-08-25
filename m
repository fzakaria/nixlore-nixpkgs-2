From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsCross.avr.buildPackages.gcc: workaround log limit on hydra
Date: Wed, 25 Aug 2021 22:37:21 +0000
Message-ID: <135692.c905922200@nixpkgs.nixlore.dev>
In-Reply-To: <135692@nixpkgs.nixlore.dev>
References: <135692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135692#issuecomment-905922200
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems you are correct, added the fix for gcc11 as well. Before:

```
> nix log /nix/store/2wyx6micdjhmsfcqxf9kg71wp9gw6a0z-avr-stage-final-gcc-debug-11.1.0.drv | wc -c
159506500
```
