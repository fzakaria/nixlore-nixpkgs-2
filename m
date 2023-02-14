From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: amdvlk
Date: Tue, 14 Feb 2023 12:21:50 +0000
Message-ID: <216294.c1429662045@nixpkgs.nixlore.dev>
In-Reply-To: <216294@nixpkgs.nixlore.dev>
References: <216294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216294#issuecomment-1429662045
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was just a note that cb5727323607dd9cc1fa12a8147ce21389df6599 introduced that regression. `driversi686Linux.amdvlk` builds fine before that commit, but does not build with that commit. It would probably build if you revert that commit, but you’d have to rebuild the world, so I can’t recommend that.
So, no fix at this point. You can switch to a commit before cb5727323607dd9cc1fa12a8147ce21389df6599, if you need a working 32-bit amdvlk.

cc @fabianhjr
