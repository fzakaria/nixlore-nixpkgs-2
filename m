From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Sun, 26 Jun 2022 18:48:54 +0000
Message-ID: <176557.c1166614123@nixpkgs.nixlore.dev>
In-Reply-To: <176557@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#issuecomment-1166614123
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All tests now pass, except for a handful of flaky ones: https://hydra.nixos.org/eval/1768916?compare=1768212&full=1
Note that some tests have been renamed. These can be found in the "Removed Jobs" and "New Jobs" tabs.
Some other tests haven't themselves been renamed, but are now instantiated correctly for both supported linux architectures and therefore have gained a suffix.
