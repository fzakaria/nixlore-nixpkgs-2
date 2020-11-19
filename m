From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.dulwich: Tests segfault on master
Date: Thu, 19 Nov 2020 21:09:36 +0000
Message-ID: <104275.c730638572@nixpkgs.nixlore.dev>
In-Reply-To: <104275@nixpkgs.nixlore.dev>
References: <104275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104275#issuecomment-730638572
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

well, it doesn't fix the underlying problem. Just removes it.

I tried building dulwich from source, but it doesn't seem to fix the issue. At the beginning of the tests, it mentions "there may be some abi incompatibility" then proceeds to segfault. But I couldn't even locate where the `greenlet.greenlet` module was coming from.
