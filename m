From: "treed" <treed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-networkd: add option to assign ipv6 prefix
Date: Thu, 24 Aug 2023 22:13:07 +0000
Message-ID: <249412.c1692482889@nixpkgs.nixlore.dev>
In-Reply-To: <249412@nixpkgs.nixlore.dev>
References: <249412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249412#issuecomment-1692482889
X-GitHub-Login: treed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked against systemd.network (5) and this looks correct to me. There's also a `RouteMetric` key, which is only used if `Assign` is true, that I don't see represented.
