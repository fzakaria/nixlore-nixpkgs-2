From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs 28: flicker present (extra redraws?) on darwin, not on homebrew
Date: Fri, 25 Jun 2021 03:02:39 +0000
Message-ID: <109997.c868167126@nixpkgs.nixlore.dev>
In-Reply-To: <109997@nixpkgs.nixlore.dev>
References: <109997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109997#issuecomment-868167126
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. I think a pr setting MAC_OS_X_VERSION_MAX_ALLOWED=110200 would be accepted! I guess the only question would be whether it breaks pre big sur systems.
