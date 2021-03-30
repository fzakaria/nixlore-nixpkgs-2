From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages: 5.4 -> 5.10
Date: Tue, 30 Mar 2021 16:02:08 +0000
Message-ID: <117961.c810384521@nixpkgs.nixlore.dev>
In-Reply-To: <117961@nixpkgs.nixlore.dev>
References: <117961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117961#issuecomment-810384521
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was testing this and my NixOS guest (64GB RAM, running 5.10.26-hardened1) in VMware Workstation 16.1 somehow died (powered off) soon after starting a `btrfs scrub` on an 8TB and 16TB volume. Never saw anything like that on 5.4 despite scrubbing there too. Just FYI. (Also, I was using the bfq IO scheduler.)

![dead btrfs mnt B Screenshot 2021-03-30 155851](https://user-images.githubusercontent.com/4458/113019366-0d92f980-9171-11eb-9550-999ba50296e3.png)

Possibly related:

- https://www.spinics.net/lists/linux-btrfs/msg111677.html
- bad changes in mm being further changed in 5.10.27?
