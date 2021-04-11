From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccache: 4.2 -> 4.2.1
Date: Sun, 11 Apr 2021 18:17:08 +0000
Message-ID: <119176.c817349715@nixpkgs.nixlore.dev>
In-Reply-To: <119176@nixpkgs.nixlore.dev>
References: <119176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119176#issuecomment-817349715
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've created an upstream pull request for `env-instead-of-compgen.patch`: https://github.com/ccache/ccache/pull/835.

@r-burns It looks like the `compgen` error wasn't the cause of the test failures. It was actually an error on every test, even on Linux, but the tests still passed so it didn't get printed.
