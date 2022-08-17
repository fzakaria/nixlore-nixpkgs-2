From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pynitrokey: 0.4.9 -> 0.4.26
Date: Wed, 17 Aug 2022 11:13:46 +0000
Message-ID: <183099.c1217871390@nixpkgs.nixlore.dev>
In-Reply-To: <183099@nixpkgs.nixlore.dev>
References: <183099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183099#issuecomment-1217871390
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased it onto latest master and fixed an issue with cross-compilation (`libusbsio` used `targetPlatform` instead of `hostPlatform` for determining the library architecture).
