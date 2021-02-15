From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmware-horizon-client crashes upon attempting to connect
Date: Mon, 15 Feb 2021 14:07:44 +0000
Message-ID: <109312.c779245896@nixpkgs.nixlore.dev>
In-Reply-To: <109312@nixpkgs.nixlore.dev>
References: <109312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109312#issuecomment-779245896
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a crash on signin, shall I open a new issue?

```
2021-02-15 13:24:17.818+00:00: vmware-view 26105| Failed to open file “/etc/vmware/udpProxy/config”: No such file or directory
2021-02-15 13:24:17.891+00:00: vmware-view 26105| cdk_window_set_multi_monitors Invalid desktop.
2021-02-15 13:24:17.945+00:00: vmware-view 26105| CdkConnection_CheckPeerReachabilityImpl: peer reachability check returns 1 with error 0.
2021-02-15 13:24:17.946+00:00: vmware-view 26105| udpProxyLib: FECHostSocket_Specialise: failed to get desired receive bufsize: 425984, errno 115

2021-02-15 13:24:17.946+00:00: vmware-view 26105| udpProxyLib: socket 101 transition to state SYN_SENT, reason FECSocketDoConnect refCount 4

2021-02-15 13:24:18.014+00:00: vmware-view 26105| udpProxyLib: socket 101 transition to state CLOSED, reason FECSocketDoClose refCount 6

2021-02-15 13:24:18.014+00:00: vmware-view 26105| udpProxyLib: FECSocketDestroy: Destroying listen socket 101

2021-02-15 13:24:18.161+00:00: vmware-view 26105| IP protocol type is unknown: 0
2021-02-15 13:24:18.161+00:00: vmware-view 26105| IP protocol type is unknown: 0
2021-02-15 13:24:18.870+00:00: vmware-view 26105| IP protocol type is unknown: 0
munmap_chunk(): invalid pointer
/nix/store/ncycm3f0kw49hyd2bl7rvrk5gvcffr19-vmwareHorizonClientFiles/bin/vmware-view: line 86: 26105 Aborted                 (core dumped) "$binPath/bin/$binFile" "$@"
```
