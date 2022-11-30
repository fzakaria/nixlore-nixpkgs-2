From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_14: Fix build on aarch64-linux
Date: Wed, 30 Nov 2022 10:14:27 +0000
Message-ID: <201485.c1331921998@nixpkgs.nixlore.dev>
In-Reply-To: <201485@nixpkgs.nixlore.dev>
References: <201485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201485#issuecomment-1331921998
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can't go directly to master.  OfBorg doesn't check this for aarch64-linux, but it is a large rebuild:
```
Estimating rebuild amount by counting changed Hydra jobs (parallel=unset).
  14523 aarch64-linux
```
