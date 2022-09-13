From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.openwrt-luci-rpc: 1.1.11 -> 1.1.12
Date: Tue, 13 Sep 2022 07:11:51 +0000
Message-ID: <191001.c1244994454@nixpkgs.nixlore.dev>
In-Reply-To: <191001@nixpkgs.nixlore.dev>
References: <191001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191001#issuecomment-1244994454
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New version just adds a minor fix to support newer versions of OpenWRT: https://github.com/fbradyirl/openwrt-luci-rpc/compare/v1.1.11...v1.1.12

Looks good to me.

I'm in between routers and don't have OpenWRT running at the moment so I can't actually confirm functionality. The change is minor though so I think it's low risk.

@fabaff @FRidh If it's straightforward for one of you to test this, that would be great - i.e. through Home Assistant or directly against an OpenWRT router with the luci-mod-rpc package (see  [usage instructions](https://openwrt-luci-rpc.readthedocs.io/en/latest/usage.html))
