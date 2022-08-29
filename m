From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 5.11.{1.8356,3.3882} -> 5.11.{9.10046,10.4400}
Date: Mon, 29 Aug 2022 07:59:17 +0000
Message-ID: <188774.c1229917838@nixpkgs.nixlore.dev>
In-Reply-To: <188774@nixpkgs.nixlore.dev>
References: <188774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188774#issuecomment-1229917838
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I make it update versions and hashes for all platforms, or is there a reason it's only supposed to do an update for the platform it's being run on?

Making the update script update all platforms at once would be great, but we can live without this feature. In any case, I still would like to make sure the update script works properly in this PR, at least *for the host machine
