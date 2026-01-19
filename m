From: "aykevl" <aykevl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Byobu doesn't work
Date: Mon, 19 Jan 2026 07:36:38 +0000
Message-ID: <131353.c3766887727@nixpkgs.nixlore.dev>
In-Reply-To: <131353@nixpkgs.nixlore.dev>
References: <131353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131353#issuecomment-3766887727
X-GitHub-Login: aykevl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this as well, not just that `byobu-enable` would cause SSH connections to exit immediately but just running `byobu` also exited immediately. I fixed the latter problem by changing `.config/byobu/backend` to `BYOBU_BACKEND=tmux`, apparently at first start it had created the file with `BYOBU_BACKEND=`. So at least I can start byobu manually now.
