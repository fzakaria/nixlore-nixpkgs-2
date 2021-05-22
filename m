From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/botamusique: init
Date: Sat, 22 May 2021 15:58:29 +0000
Message-ID: <121626.c846427855@nixpkgs.nixlore.dev>
In-Reply-To: <121626@nixpkgs.nixlore.dev>
References: <121626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121626#issuecomment-846427855
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to the latest version, that disables fetching the changelog, when autoupdates are disabled. This allows me to drop the patch I applied to the package in the nixos test.

<s>Test currently doesn't complete, due to murmur being unable to find grpc.</s>
Fixed in #124030.
