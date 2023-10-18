From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/network-interfaces-systemd: support and require defaultGateway.interface
Date: Wed, 18 Oct 2023 19:13:46 +0000
Message-ID: <258695.c1769166042@nixpkgs.nixlore.dev>
In-Reply-To: <258695@nixpkgs.nixlore.dev>
References: <258695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258695#issuecomment-1769166042
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it seems I DID have a forgotten nixos configuration that was setting some manual `networking.*` settings. I've both removed that, and removed the unnecessary `useNetworkd` and am no longer seeing any issues. This was my mistake, but I appreciate the debugging tip for the future/others. Thank you for the fast, helpful reply @Majiir !
