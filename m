From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggested Ceph package improvements
Date: Tue, 11 Feb 2025 05:19:20 +0000
Message-ID: <147801.c2649819930@nixpkgs.nixlore.dev>
In-Reply-To: <147801@nixpkgs.nixlore.dev>
References: <147801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147801#issuecomment-2649819930
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you explain a bit of your usecase?

@ca5ua1 How exactly do I mean? I mean this specific issue:

> E.g. if `ceph-fuse` crashes, `systemd` will not restart it and there's nothing you can do about it.

I'm not sure how to elaborate further on that -- what you describe in 

> even if cephfs becomes unavailable due to drive problems

doesn't sound like the `ceph-fuse` process crashing, which is what I'm talking about.

For example when it throws an exception or gets OOM-killed.
