From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.signal-desktop is failing on master
Date: Fri, 22 Jul 2022 13:30:06 +0000
Message-ID: <181463.c1192576938@nixpkgs.nixlore.dev>
In-Reply-To: <181463@nixpkgs.nixlore.dev>
References: <181463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181463#issuecomment-1192576938
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried bisecting the issue, but running the test (`nix build .nixosTests.signal-desktop`) requires mass rebuilds for most of the commits, so at least on my machine it's not feasible to find the faulty commit in a timely manner.
