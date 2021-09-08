From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipfs: default to not listen on the local network
Date: Wed, 08 Sep 2021 15:51:44 +0000
Message-ID: <137070.c915359292@nixpkgs.nixlore.dev>
In-Reply-To: <137070@nixpkgs.nixlore.dev>
References: <137070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137070#issuecomment-915359292
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no problem.
I don't mind waiting a bit longer.

how about adding it in the section `## Other Notable Changes {#sec-release-21.11-notable-changes}`

how about the following
```
ipfs now defaults to not listening on you local network. This setting was change as server providers won't accept port scanning on their private network. If you are running on a network you own, feel free to change the setting `ipfs.localDiscovery = true;`
```

I'm not sure what the benefits of enabling this are, otherwise I would have included them and the disadvantages incurred in having this changed.
