From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: webkitgtk fails to build on both hydra (out of disk) and locally (OOM)
Date: Thu, 20 May 2021 20:08:17 +0000
Message-ID: <123800.c845442463@nixpkgs.nixlore.dev>
In-Reply-To: <123800@nixpkgs.nixlore.dev>
References: <123800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123800#issuecomment-845442463
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When building locally on a machine with 32G of memory, the build also fails, but this time with out of memory errors.

You probably need to limit your `--cores`.  IIRC with 32G RAM, 32 cores is too much and I now use 16.  Similarly with firefox+thunderbird.  I don't know what else to do... the build systems (used by those projects) just aren't clever enough for this.

I restarted the Hydra build.
