From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{mocket,samsunsgtvws,segments,csvw}: update
Date: Tue, 19 Jan 2021 17:28:55 +0000
Message-ID: <109515.c762998100@nixpkgs.nixlore.dev>
In-Reply-To: <109515@nixpkgs.nixlore.dev>
References: <109515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109515#issuecomment-762998100
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> class unittest.IsolatedAsyncioTestCase(methodName='runTest')
>
>    This class provides an API similar to TestCase and also accepts coroutines as test functions.
>
>    New in version 3.8.

Aha, fixed by ignoring `tests38` on pythonOlder 3.8.
