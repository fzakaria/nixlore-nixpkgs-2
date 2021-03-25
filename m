From: "ldesgoui" <ldesgoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord requires upgrade to 0.0.12
Date: Thu, 25 Mar 2021 20:21:11 +0000
Message-ID: <97828.c807415546@nixpkgs.nixlore.dev>
In-Reply-To: <97828@nixpkgs.nixlore.dev>
References: <97828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97828#issuecomment-807415546
X-GitHub-Login: ldesgoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think there is a good resolution for this problem within the constraints of `nixpkgs` and its infrastructure limitations at the moment, we have discussed this at length at this point, there is no real point to keep this issue open.
The "easy" solution at the moment is installing from `archive/master.tar.gz` whenever the update PR is merged.
A potential solution is writing a script that manages a pin locally.
