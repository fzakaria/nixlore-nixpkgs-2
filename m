From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.networking.networkd.macvlan fails nondeterministically
Date: Mon, 31 Aug 2020 00:40:39 +0000
Message-ID: <96709.c683495193@nixpkgs.nixlore.dev>
In-Reply-To: <96709@nixpkgs.nixlore.dev>
References: <96709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96709#issuecomment-683495193
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have a lot of channel blockers currently, so I recommend to also purpose revert this one. Though it sounds like it's only `macvlan` with issues, so perhaps comment it linking to this issue. We can always re-add it.
