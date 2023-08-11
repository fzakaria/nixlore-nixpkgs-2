From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glog: disable broken test under clang
Date: Fri, 11 Aug 2023 20:47:47 +0000
Message-ID: <248537.r1574349467@nixpkgs.nixlore.dev>
In-Reply-To: <248537@nixpkgs.nixlore.dev>
References: <248537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248537#pullrequestreview-1574349467
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Unfortunately I think even more failing tests have come up since I last looked at this. With `doCheck = true` on x86_64-darwin, I see failures in `logging_custom_prefix`, `logging`, and `mock-log`.
