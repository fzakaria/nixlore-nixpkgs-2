From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish: 3.3.1 -> 3.4.0
Date: Mon, 14 Mar 2022 19:49:31 +0000
Message-ID: <163968.c1067221209@nixpkgs.nixlore.dev>
In-Reply-To: <163968@nixpkgs.nixlore.dev>
References: <163968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163968#issuecomment-1067221209
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From that issue, it seems that the pexpect tests are just flaky (and indeed, I was able to get a few successful builds on the community box every once in a while). Would you please disable the tests that they think are most likely to be flaky (i.e. all the pexpect tests and the `history_*` tests) and leave a link back to that issue? 🙏
