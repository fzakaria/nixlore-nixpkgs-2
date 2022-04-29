From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: 0.4.6.10 -> 0.4.7.7
Date: Fri, 29 Apr 2022 12:06:02 +0000
Message-ID: <170682.c1113236259@nixpkgs.nixlore.dev>
In-Reply-To: <170682@nixpkgs.nixlore.dev>
References: <170682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170682#issuecomment-1113236259
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't seem like this is NixOS specific -- I noticed someone on the Tor side is working on adding arm64 CI, and the test fails similarly in their runs: https://gitlab.torproject.org/eighthave/tor/-/jobs/128518

Maybe we should build Tor on aarch64 with the sandbox disabled? (I think it can be optionally disabled, at least by not providing a libseccomp input?)
