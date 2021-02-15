From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/networking: fix DHCP race condition
Date: Mon, 15 Feb 2021 16:15:31 +0000
Message-ID: <112674.r590612118@nixpkgs.nixlore.dev>
In-Reply-To: <112674@nixpkgs.nixlore.dev>
References: <112674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112674#pullrequestreview-590612118
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

There are some oddities with the DHCPv6 config as well (the range seems to be only a single address), but that test doesn't seem to use IPv6 in any meaningful way.

Reviewed-by: hmenke <hmenke@users.noreply.github.com>
