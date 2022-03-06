From: "Congee" <Congee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s: enable enableUnifiedCgroupHierarchy
Date: Sun, 06 Mar 2022 23:22:21 +0000
Message-ID: <162866.c1060061749@nixpkgs.nixlore.dev>
In-Reply-To: <162866@nixpkgs.nixlore.dev>
References: <162866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162866#issuecomment-1060061749
X-GitHub-Login: Congee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Honestly, I don't know, as I am still unable to get k3s running.
> > check-config actually complains about cgroupsv2 and running `k3s server` gave me an error `failed to find cpu cgroup (v2)`. However, after rebooting, cgroupv2 related error is gone, but, I see another cgroup related error that may not be related to this PR.
> > > "Failed to get the kubelet's cgroup. Kubelet system container metrics may be missing." err="mountpoint for cpu not found"
> > 
> > 
> > I've been using the xanmod 5.15.2 kernel with NixOS 21.11. It seems ok to not backport, though.
> 
> This PR targets master. Test with master please.

Sorry didn't make it clear. That was about backporting to 21.11. So, I have to test with 21.11 without this PR.

@euank Just tested with linuxPackages_latest instead of the xanmod kernel in 21.11. `k3s` works. So no backport is needed at least in my case.
