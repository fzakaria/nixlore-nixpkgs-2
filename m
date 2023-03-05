From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monero-{cli,gui}: 0.18.1.2 -> 0.18.2.0
Date: Sun, 05 Mar 2023 10:22:17 +0000
Message-ID: <219570.c1455048945@nixpkgs.nixlore.dev>
In-Reply-To: <219570@nixpkgs.nixlore.dev>
References: <219570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219570#issuecomment-1455048945
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How much time we are saving by not fetching the submodules of miniupnp, randomx, rapidjson?

Can you time how long does it take to fetch the repo with and without c47379d5e1d4ecb3123db1452d68d1da372132fb?

I'd prefer not to complicate the update process if we save only couple of seconds.
