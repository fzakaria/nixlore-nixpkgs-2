From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: quote some shell command lines
Date: Fri, 30 Dec 2022 17:16:20 +0000
Message-ID: <208354.c1368018635@nixpkgs.nixlore.dev>
In-Reply-To: <208354@nixpkgs.nixlore.dev>
References: <208354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208354#issuecomment-1368018635
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's a great idea to make the calls more robust. just a thought: how about using [`shlex`](https://docs.python.org/3/library/shlex.html#shlex.quote) so that they are even more robust?
