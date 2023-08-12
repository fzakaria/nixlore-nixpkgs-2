From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] valhalla: 3.1.0 -> 3.4.0
Date: Sat, 12 Aug 2023 10:47:46 +0000
Message-ID: <248414.r1575023243@nixpkgs.nixlore.dev>
In-Reply-To: <248414@nixpkgs.nixlore.dev>
References: <248414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248414#pullrequestreview-1575023243
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Unfortunately, osmscout-server doesn't yet support valhalla 3.4 (See [here](https://github.com/rinigus/osmscout-server/issues/418) and [here](https://github.com/rinigus/osmscout-server/tree/master/data)). Since osmscout-server is currently the only package in nixpkgs which uses valhalla, I have kept valhalla at 3.1 until it supports 3.4 (in theory, osmscout-server supports valhalla 3.2.1, but I've only tried updating to 3.4 so far).
