From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Musl as default instead of glibc
Date: Thu, 11 Jun 2020 17:33:41 +0000
Message-ID: <90147.c642828043@nixpkgs.nixlore.dev>
In-Reply-To: <90147@nixpkgs.nixlore.dev>
References: <90147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90147#issuecomment-642828043
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, now I recalled that systemd tends to be problematic: https://github.com/NixOS/nixpkgs/pull/37715

Part of the reason will be that systemd does lots of low-level stuff, another part that people choosing "lightweight" libcs usually don't care much for systemd... for some mysterious reasons ;-)    (the correlation might go both ways)

Of course, problems can be patched, etc.  For most packages one can probably find a solution somewhere already.  The key question there would be whether there's enough motivation to maintain also this divergence from majority.
