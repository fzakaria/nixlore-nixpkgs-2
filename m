From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `tests.systemd-networkd` occasionally breaks
Date: Sun, 30 Aug 2020 05:05:39 +0000
Message-ID: <96642.c683376899@nixpkgs.nixlore.dev>
In-Reply-To: <96642@nixpkgs.nixlore.dev>
References: <96642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96642#issuecomment-683376899
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing that having the pings be `wait_until_succeeds` would resolve this, unless we want to assert that `wait-online.service` actually ensures that the peers are fully connected?
