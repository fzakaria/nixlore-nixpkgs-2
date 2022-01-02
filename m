From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mizani: add missing dependency
Date: Sun, 02 Jan 2022 20:19:59 +0000
Message-ID: <153096.c1003769689@nixpkgs.nixlore.dev>
In-Reply-To: <153096@nixpkgs.nixlore.dev>
References: <153096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153096#issuecomment-1003769689
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is this breaking now? src hasn't changed and the tests all passed when I packaged it originally. These changes LGTM except I don't understand why it's only breaking now.

In the past, `scipy` was pulled in by `pandas` I assume. Upstream added [it](https://github.com/has2k1/mizani/blob/master/setup.py#L40) in the meantime to make sure that `scipy` is available during runtime.
