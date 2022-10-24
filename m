From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable amd_pstate
Date: Mon, 24 Oct 2022 03:27:46 +0000
Message-ID: <197295.c1288364499@nixpkgs.nixlore.dev>
In-Reply-To: <197295@nixpkgs.nixlore.dev>
References: <197295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197295#issuecomment-1288364499
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As I said, I have no idea whether or not it would break on hardware different than ours. I would gladly set it to `yes` if I were certain it doesn't cause inconveniences.

AFAIK compling this as builtin rather than a kmod shouldn't cause breakage. (Though I don't have any non-ryzen cpu to test)
