From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using ZFS on desktop with stock kernel is bad experience
Date: Wed, 03 Aug 2022 01:08:55 +0000
Message-ID: <169457.c1203370125@nixpkgs.nixlore.dev>
In-Reply-To: <169457@nixpkgs.nixlore.dev>
References: <169457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169457#issuecomment-1203370125
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scheduling under load is a difficult problem to solve. 

Can you isolate where the block latency is coming from? `iostat -x` and `zpool iostat -vl` are good debugging tools to identify if the latency is coming from the kernel or the device.
