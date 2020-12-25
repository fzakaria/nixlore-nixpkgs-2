From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: 14.0.2 -> 15.0.1
Date: Fri, 25 Dec 2020 16:11:28 +0000
Message-ID: <107547.c751267387@nixpkgs.nixlore.dev>
In-Reply-To: <107547@nixpkgs.nixlore.dev>
References: <107547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107547#issuecomment-751267387
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> **Packages that didn't work and work on master:**
> 
>     * arduino: Crashes after splash screen, works with jdk14
> 
>     * jitsi-videobridge (via nixos/tests/jitsi-meet.nix): Unrecognized VM option 'UseConcMarkSweepGC', see [jitsi/jitsi-videobridge#1547](https://github.com/jitsi/jitsi-videobridge/issues/1547)

Thanks for the report. So we should add commits that will pin them to jdk14.
