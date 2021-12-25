From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod: remove duplicate android kernel options, and enable WineSync
Date: Sat, 25 Dec 2021 20:59:44 +0000
Message-ID: <152122.c1001072094@nixpkgs.nixlore.dev>
In-Reply-To: <152122@nixpkgs.nixlore.dev>
References: <152122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152122#issuecomment-1001072094
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> since this is touching the kernel shouldn't this go into staging bc of rebuilds?

its not touching the common config so this only rebuilds the xanmod packages so there's less than 500 rebuilds
and rebuilding is currently broken so this would go into master anyways
