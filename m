From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/modules: optimize byName
Date: Mon, 10 Jan 2022 13:05:49 +0000
Message-ID: <152046.c1008855119@nixpkgs.nixlore.dev>
In-Reply-To: <152046@nixpkgs.nixlore.dev>
References: <152046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152046#issuecomment-1008855119
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant stats:
final heap size reduction
ofborg: -1.63%
nix master: -5.25%

total allocations reduction
ofborg: -0.61%
nix master: -3.25%

time: no reliable data
caveat: master ran on a different expression than ofborg
