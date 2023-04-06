From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.bin.core{,-big}: fix cross compilation
Date: Thu, 06 Apr 2023 05:54:33 +0000
Message-ID: <223303.r1374092477@nixpkgs.nixlore.dev>
In-Reply-To: <223303@nixpkgs.nixlore.dev>
References: <223303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223303#pullrequestreview-1374092477
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It's been a long long time since I used TeX.  However:

I verified with `nix-diff` that the only change to the native-compile `drv` is adding a new output (`dev`) and two lines of `postInstall` that populate that new output.

So the risk of breakage here is very small.

If ofborg succeeds with the two builds I asked it to do, I intend to merge this.

Reviewed-by: ghost <ghost@users.noreply.github.com>
