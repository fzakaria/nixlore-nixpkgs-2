From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluffychat: 1.12.1 -> 1.13.0
Date: Tue, 15 Aug 2023 11:09:52 +0000
Message-ID: <249056.c1678763135@nixpkgs.nixlore.dev>
In-Reply-To: <249056@nixpkgs.nixlore.dev>
References: <249056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249056#issuecomment-1678763135
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be worth trying something like
`preBuild="export CXXFLAGS="$CXXFLAGS -L${mesa.lib} -lgbm -L${libdrm.lib} -ldrm"`

what is the error you get when running?
