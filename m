From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] Cura 5.0
Date: Wed, 28 Dec 2022 16:22:32 +0000
Message-ID: <175191.c1366770467@nixpkgs.nixlore.dev>
In-Reply-To: <175191@nixpkgs.nixlore.dev>
References: <175191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175191#issuecomment-1366770467
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made PR #208124 for Cura 5.2.1 where I've come a bit further and with less hacks, based on Alpine's packages.

`curaengine` seems to build, but the `cura` main package still needs to be updated.

It would be great if somebody could try that.

Some inspiration might be taken from @LunNova's branch https://github.com/LunNova/nixpkgs/commits/lunnova/cura-upgrade-2 for that (which I found linked somewhere).
