From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 1.6.12 -> 2.0.10
Date: Wed, 07 Apr 2021 07:43:45 +0000
Message-ID: <110863.c814684504@nixpkgs.nixlore.dev>
In-Reply-To: <110863@nixpkgs.nixlore.dev>
References: <110863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110863#issuecomment-814684504
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to, but didn't have a chance to work through the module, so I suggest we do this.

1. revert this 
2. introduce a new mosquitto2 with this version
3. introduce mosquitto1 with the latest 1.6.x
4. make mosquitto an alias for mosquitto1

1.6 is still maintained (and there are some security fixes we need) so we can then always add proper support in the nixos module.
