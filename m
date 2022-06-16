From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-22.05] jansson: 2.13.1 -> 2.14
Date: Thu, 16 Jun 2022 09:06:32 +0000
Message-ID: <176663.c1157418484@nixpkgs.nixlore.dev>
In-Reply-To: <176663@nixpkgs.nixlore.dev>
References: <176663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176663#issuecomment-1157418484
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This [broke](https://hydra.nixos.org/build/180440744) `networkmanager`:
```
meson.build:269:2: ERROR: Assert failed: Unable to determine Jansson SONAME
```
I [can't see](https://hydra.nixos.org/job/nixpkgs/staging-next/networkmanager.x86_64-linux) the error on `staging-next` though.
