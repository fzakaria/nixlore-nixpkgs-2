From: "matrss" <matrss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yash: 2.54 -> 2.55
Date: Fri, 25 Aug 2023 16:53:52 +0000
Message-ID: <251361.c1693665886@nixpkgs.nixlore.dev>
In-Reply-To: <251361@nixpkgs.nixlore.dev>
References: <251361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251361#issuecomment-1693665886
X-GitHub-Login: matrss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test suite for getoptions against yash has been broken since the last update of yash already. I wrote something about that here: https://github.com/NixOS/nixpkgs/pull/218264#pullrequestreview-1434402054. I filed an issue with shellspec, since I think the issue is coming from there, but nothing was done about it yet. I'd say we should just disable the tests of getoptions against yash for now.

Edit: PR to disable the test suite against yash is in #251408
