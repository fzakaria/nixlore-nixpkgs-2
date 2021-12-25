From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod: remove duplicate android kernel options, and enable WineSync
Date: Sat, 25 Dec 2021 19:08:40 +0000
Message-ID: <152122.c1001062969@nixpkgs.nixlore.dev>
In-Reply-To: <152122@nixpkgs.nixlore.dev>
References: <152122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152122#issuecomment-1001062969
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it would be better to remove the dupe android options from the xanmod config or changed the main config to a module

it would be nice if someone investigated if the options added in https://github.com/NixOS/nixpkgs/pull/145768/files can be made modules instead of builtins, its not good to have many unneeded to most builtins.
