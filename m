From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.urllib3: 1.26.14 -> 2.0.3
Date: Mon, 10 Jul 2023 04:36:45 +0000
Message-ID: <241825.c1628148975@nixpkgs.nixlore.dev>
In-Reply-To: <241825@nixpkgs.nixlore.dev>
References: <241825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241825#issuecomment-1628148975
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I discovered that `botocore` truly isn't ready yet. `urllib3` made changes to its implementation of `HTTPConnection` in https://github.com/urllib3/urllib3/pull/2565 which breaks `botocore`'s implementation to support "100 Continue" HTTP responses from servers. I will try to work on a fix upstream.
