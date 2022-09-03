From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/virtualisation/linode-image: init
Date: Sat, 03 Sep 2022 18:47:41 +0000
Message-ID: <155426.c1236180848@nixpkgs.nixlore.dev>
In-Reply-To: <155426@nixpkgs.nixlore.dev>
References: <155426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155426#issuecomment-1236180848
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like all of the review items have been addressed now, aside from the one open question about "predictable interface names" which I think should probably not be changed given it would (ironically) make interface names unpredictable for the config, possibly different for different Linode hypervisor hosts, and there are interface name dependent config items like `networking.interfaces.eth0.useDHCP`

Did you have any other comments on this PR @SuperSandro2000? (Thank you for the review, by the way!)
