From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryfs: 0.10.2 -> 0.11.1
Date: Thu, 23 Dec 2021 17:15:25 +0000
Message-ID: <151886.c1000433357@nixpkgs.nixlore.dev>
In-Reply-To: <151886@nixpkgs.nixlore.dev>
References: <151886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151886#issuecomment-1000433357
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bit of searching led me to boostorg/process#55 and #144610. It seems that using a newer version of Boost fixes the problem, so I updated the above patch to use `pkgs.boost17x` instead. After applying the patch, cryfs now builds and the tests pass too.
