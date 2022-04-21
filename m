From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using ZFS on desktop with stock kernel is bad experience
Date: Thu, 21 Apr 2022 18:19:19 +0000
Message-ID: <169457.c1105598673@nixpkgs.nixlore.dev>
In-Reply-To: <169457@nixpkgs.nixlore.dev>
References: <169457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169457#issuecomment-1105598673
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i am also super interested in having a responsive system with zfs.
when my system gets over some level of load the amount of short lags and sound stuttering (esp. on recording) heavily increases.
Before nix i was on an arch install and at least i havent noticed similar things before.
Got a 2700X on the machine here, which should be able to handle my workloads very easy. Sadly i did not (yet) take a deep dive on the issue.
At least what i could say when i had tried it, the zen kernel did serve less stuttering, or at least i did notice less of it (but like said havent done benchmarks or something to measure).

But at some point i switched back as i currently dont understand how to keep zfs modules and zen kernel in sync, and the zfs module has a nice variable for pointing to compatible kernel versions, which is useful for newbies like me. :)
