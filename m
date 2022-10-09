From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: 2022.07 -> 2022.10
Date: Sun, 09 Oct 2022 19:54:25 +0000
Message-ID: <195240.c1272616217@nixpkgs.nixlore.dev>
In-Reply-To: <195240@nixpkgs.nixlore.dev>
References: <195240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195240#issuecomment-1272616217
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/195275 for the TF-A fix.

With the fix, all aarch64 and armv7l U-Boot builds build, except `ubootOdroidC2`, which fails due to *another* issue with TF-A.

I am not able to boot any of the systems currently.
