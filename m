From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] julia: init julia_16
Date: Fri, 02 Apr 2021 17:46:02 +0000
Message-ID: <118000.c812637103@nixpkgs.nixlore.dev>
In-Reply-To: <118000@nixpkgs.nixlore.dev>
References: <118000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118000#issuecomment-812637103
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are the official Julia unit tests passing cleanly with this expression? I saw no `doCheck = true;` and I have an alternative expression for v1.6.0 based on the cleaned up one I made for v1.0.5 in a different PR, but I have not yet had the cycles to chase down all the test failures (hopefully Easter will remedy this).

There are a bunch of tests run after building, not sure if that's the entire test suite or not, but it's the same as all of the previous julia derivations.
