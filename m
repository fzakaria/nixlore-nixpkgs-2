From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/network-interfaces-systemd: support and require defaultGateway.interface
Date: Wed, 18 Oct 2023 16:19:43 +0000
Message-ID: <258695.c1768890669@nixpkgs.nixlore.dev>
In-Reply-To: <258695@nixpkgs.nixlore.dev>
References: <258695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258695#issuecomment-1768890669
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can someone add some commentary on how to handle updating for this PR?

For example, I `useNetworkd`, but I don't use any of the convenience nixos module options for configuring networkd, I basically do it all by hand with `systemd.network.*`. It seems odd that I'm now being forced to use one of the other networking options, and I'm not sure I understand what "issue" I was supposedly experiencing that this resolved.
