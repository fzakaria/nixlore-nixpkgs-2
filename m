From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos test ref/04 better control test env symbols
Date: Fri, 20 Aug 2021 17:01:03 +0000
Message-ID: <125992.c902830123@nixpkgs.nixlore.dev>
In-Reply-To: <125992@nixpkgs.nixlore.dev>
References: <125992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125992#issuecomment-902830123
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some tests were broken over long term.  We don't have thorough CI options currently (you know OfBorg).  Anyway, at this point I expect it's easiest to look at the diff
https://hydra.nixos.org/eval/1697684?compare=1697395&full=1#tabs-now-fail
(while skipping all `hardened` ones and some other regressions)

... and try fixing the failed ones locally.  Preferably the channel-blocking ones first: https://hydra.nixos.org/build/150398275#tabs-constituents
