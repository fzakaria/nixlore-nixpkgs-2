From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jool: add service for setting up SIIT/NAT64
Date: Mon, 03 Jul 2023 13:52:35 +0000
Message-ID: <240982.c1618327274@nixpkgs.nixlore.dev>
In-Reply-To: <240982@nixpkgs.nixlore.dev>
References: <240982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240982#issuecomment-1618327274
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Furthermore and hypothetically, if you want to run this in VRFs or network namespaces to do L3 or L2 isolation, there must be different instances, like in the mentioned PR.

I'm over my head with these things, but as far as I understand Jool does not support VRF. Multiple instances in different network namespaces do work, but it would required to execute the `jool file` commands in `ip netns exec`, which neither this or the other PR does.

Anyway, I implemented multiple instances as requested.
