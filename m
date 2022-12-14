From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 24.3 -> 25.1
Date: Wed, 14 Dec 2022 00:56:56 +0000
Message-ID: <205988.c1350193477@nixpkgs.nixlore.dev>
In-Reply-To: <205988@nixpkgs.nixlore.dev>
References: <205988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205988#issuecomment-1350193477
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should target staging branch instead of master, because cmake is a dependecy of a huge amount of packages.

I remember that there is a complicated set of git commands that should be made in order to fix this - rebasing via github interface generates a truckload of trash and the bots go crazy. For now, just ignore it.
