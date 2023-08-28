From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] python310Packages.flask-cors: 3.0.10 -> 4.0.0
Date: Mon, 28 Aug 2023 04:49:27 +0000
Message-ID: <249438.c1695002856@nixpkgs.nixlore.dev>
In-Reply-To: <249438@nixpkgs.nixlore.dev>
References: <249438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249438#issuecomment-1695002856
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only reason this causes so many rebuilds is because `moto` depends on it. Would you mind double checking that `moto` builds with this change? If so, I think we can retarget this onto `staging` and go with it without waiting for `python-updates`, which is a little logjammed right now with an update changing the default Python version to 3.11.
