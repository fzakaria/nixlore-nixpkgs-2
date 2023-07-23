From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.aiohttp: 3.8.4 -> 3.8.5
Date: Sun, 23 Jul 2023 11:56:13 +0000
Message-ID: <244527.c1646820906@nixpkgs.nixlore.dev>
In-Reply-To: <244527@nixpkgs.nixlore.dev>
References: <244527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244527#issuecomment-1646820906
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for information, not sure if it's relevant.
Upon testing a PR on staging, I kept getting failures for this package on linux-x86_64
I had to disable the file 
`    "test_web_sendfile_functional.py"`
that had 5 failures that were "ignored exception in ...".
Maybe that just happened on my local, but I'm leaving this for reference in case there are problems on staging later on.
