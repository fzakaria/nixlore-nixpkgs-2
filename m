From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evaluation error blocking nixos-unstable
Date: Sun, 31 Oct 2021 12:53:55 +0000
Message-ID: <143937.c955695193@nixpkgs.nixlore.dev>
In-Reply-To: <143937@nixpkgs.nixlore.dev>
References: <143937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143937#issuecomment-955695193
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think I can do the bisection properly.  On `bffe6436` it ran relatively normally for about 80 minutes and then suddenly started to consume way too much RAM.  When I killed it, it used 16G RSS + 17G swap (compressed in zram but still).

Well, I could assume that these explosions only happen in `bad` cases (or that the waste is bad in itself), though it's still quite annoying.  If someone can do this with more RAM, it might work better.
