From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipfs: default to not listen on the local network
Date: Wed, 08 Sep 2021 09:22:30 +0000
Message-ID: <137070.c915068685@nixpkgs.nixlore.dev>
In-Reply-To: <137070@nixpkgs.nixlore.dev>
References: <137070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137070#issuecomment-915068685
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is this needed anyways? Setting `services.ipfs.localDiscovery` to false already executes `ipfs --offline config profile apply server` before starting the daemon, which adds this list automatically. The documentation of that NixOS option also states
> Whether to enable local discovery for the ipfs daemon. This will allow ipfs to scan ports on your local network. Some hosting services will ban you if you do this.
