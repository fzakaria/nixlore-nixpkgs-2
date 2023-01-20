From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kwin becomes unresponsive, upstream bug?
Date: Fri, 20 Jan 2023 18:34:14 +0000
Message-ID: <206868.c1398783017@nixpkgs.nixlore.dev>
In-Reply-To: <206868@nixpkgs.nixlore.dev>
References: <206868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206868#issuecomment-1398783017
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I glanced at the commits quickly, and the culprit is reachable from all 22.2.x and doesn't appear reverted on the branch yet.  (and it's been declared unmaintained in the meantime)  Well, maybe it's possible to simply pick the revert pair that landed in 22.3.x, but I don't know the code-base.
