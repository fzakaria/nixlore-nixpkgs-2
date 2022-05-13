From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost179: init at 1.79.0
Date: Fri, 13 May 2022 11:07:51 +0000
Message-ID: <172708.c1125938242@nixpkgs.nixlore.dev>
In-Reply-To: <172708@nixpkgs.nixlore.dev>
References: <172708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172708#issuecomment-1125938242
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to reshuffle default boost versions, I'd suggest to:
- base on some commit with few failures, probably from https://hydra.nixos.org/jobset/nixpkgs/trunk
- file a (different) PR and ping me, so I can create a jobset
- people can watch comparison between the two and keep fixing regressions
- merge when ready

I think it's too late for 22.05, but it certainly is possible to do all except the merge step already.

_Actually the whole post would hold for almost any change with higher likelihood of breakage._
