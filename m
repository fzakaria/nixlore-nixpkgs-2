From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnum4: build html and plain text documentation
Date: Sun, 29 Aug 2021 01:18:09 +0000
Message-ID: <136042.r741066985@nixpkgs.nixlore.dev>
In-Reply-To: <136042@nixpkgs.nixlore.dev>
References: <136042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136042#pullrequestreview-741066985
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When implemented as a separate `m4-doc` package, this is not easily discoverable. It should be possible to add an optional argument (`isBootstrap ? false` or `withManual ? true`) to `gnum4` to build without documentation in bootstrap and with documentation in the final package set.
