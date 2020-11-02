From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [20.09] ghc:8.10.2Binary bootstrap for 8.8 on aarch64 (NixOS#97407) #101214
Date: Mon, 02 Nov 2020 14:28:44 +0000
Message-ID: <102477.r521676987@nixpkgs.nixlore.dev>
In-Reply-To: <102477@nixpkgs.nixlore.dev>
References: <102477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102477#pullrequestreview-521676987
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@roberth Thanks for backporting this.

I'm fine with merging this in as-is, but on the previous PR, @vcunat recommended that it should be merged into `staging-next` instead of `master` because there were a huge backlog of aarch builds on hydra.

However, as of right now, there are only 420 packages in the backlog for aarch64 (on https://hydra.nixos.org/queue-summary):

![image](https://user-images.githubusercontent.com/64804/97879169-03f09b80-1d63-11eb-919f-9f857bdfca6a.png)

@vcunat Is this a lot?  Or is 420 small?  Can this be merged directly into `release-20.09`?

Reviewed-by: cdepillabout <cdepillabout@users.noreply.github.com>
