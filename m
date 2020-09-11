From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytree: disable python2.7 as it requires enum (from python3.4+)
Date: Fri, 11 Sep 2020 14:07:48 +0000
Message-ID: <97761.c691116543@nixpkgs.nixlore.dev>
In-Reply-To: <97761@nixpkgs.nixlore.dev>
References: <97761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97761#issuecomment-691116543
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at this package, only the tests require ``enum``, so we should be able to ignore those files on python2.7: https://github.com/c0fec0de/anytree/search?q=enum&unscoped_q=enum

Regardless, should use ``pythonOlder`` or ``isPy3k`` vs the whole python as a dependency.
