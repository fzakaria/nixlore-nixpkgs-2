From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: fix cross-compilation on riscv
Date: Thu, 15 Dec 2022 09:23:12 +0000
Message-ID: <204118.c1352773500@nixpkgs.nixlore.dev>
In-Reply-To: <204118@nixpkgs.nixlore.dev>
References: <204118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204118#issuecomment-1352773500
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this broke aarch64-darwin by _enabling_ assembly in there:
https://hydra.nixos.org/log/6laamx8d87av78rkp6skldvzd9bq75hs-x265-3.5.drv

Maybe you'd better include the flag _conditionally_ instead of always forcing enable/disable?
