From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcsx2: update deps needed by upstream
Date: Fri, 13 Nov 2020 03:17:00 +0000
Message-ID: <103461.c726481830@nixpkgs.nixlore.dev>
In-Reply-To: <103461@nixpkgs.nixlore.dev>
References: <103461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103461#issuecomment-726481830
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay, @samuelgrf I realized I tested on a path that already had submodules, which the fetchGithub one did not have, so that was unrelated to the sandboxing.

As a matter of fact the repository already had submodules so it's a wonder this went unnoticed for so long.

I went ahead and rebased + updated the fetch git. This should be good to merge for now, until we switch to a builtin system fmt.
