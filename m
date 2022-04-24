From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scipy doesn't build on Darwin
Date: Sun, 24 Apr 2022 22:14:42 +0000
Message-ID: <170143.c1107928298@nixpkgs.nixlore.dev>
In-Reply-To: <170143@nixpkgs.nixlore.dev>
References: <170143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170143#issuecomment-1107928298
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The too many open files sounds like it could be related to the very low default limit on open files on macOS. For me it defaults to 256, I think more recent versions have increased the limit but it's still lower than for Linux and the tests were probably written with that in mind.
