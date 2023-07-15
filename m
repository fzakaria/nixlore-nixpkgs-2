From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [backport release-23.05] tuxedo-keyboard: 3.1.4 -> 3.2.7
Date: Sat, 15 Jul 2023 05:16:37 +0000
Message-ID: <243426.c1636669381@nixpkgs.nixlore.dev>
In-Reply-To: <243426@nixpkgs.nixlore.dev>
References: <243426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243426#issuecomment-1636669381
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I guess you can consider kernels <= 5.4 unimportant.  But then, please reflect that in `meta.broken`, so that Hydra doesn't need to try building it all the time.  (nixpkgs master + backport)
