From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/device-tree: fix cross compilation for _rpi kernels
Date: Mon, 18 Jan 2021 14:49:08 +0000
Message-ID: <99378.c762296802@nixpkgs.nixlore.dev>
In-Reply-To: <99378@nixpkgs.nixlore.dev>
References: <99378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99378#issuecomment-762296802
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I think this is still a problem. I did not have time to test it again, but if I recall correctly the problem was relatively specific to the RPi zero (so armv6). I don't have time right now to test it again, but as the file changed by this PR did not change on master, I'd suspect that the problem also exists.

It should be simple to test whether this problem is gone, as I've provided a minimal working example config in the discourse referenced above. I'll see if I find some time today to run it against master and report back.
