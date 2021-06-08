From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OfBorg does not run nix-build -A tests
Date: Tue, 08 Jun 2021 08:45:41 +0000
Message-ID: <123369.c856582517@nixpkgs.nixlore.dev>
In-Reply-To: <123369@nixpkgs.nixlore.dev>
References: <123369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123369#issuecomment-856582517
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the tests to ofborg is maybe finicky, but I think we should absolutely make all of `tests` a channel blocker on Hydra. I don't see how else they can fulfill their purpose.
