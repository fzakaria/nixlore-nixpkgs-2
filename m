From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.gaphas: 3.5.0 -> 3.5.1
Date: Thu, 17 Mar 2022 13:02:03 +0000
Message-ID: <164447.r913106127@nixpkgs.nixlore.dev>
In-Reply-To: <164447@nixpkgs.nixlore.dev>
References: <164447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164447#pullrequestreview-913106127
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the issue I was having with Gaphor was because of nixpkgs-review not building pycairo, I guess. But building it through the `nix-build` method works.
