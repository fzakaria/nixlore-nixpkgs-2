From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agate: 3.0.1 -> 3.0.2
Date: Thu, 08 Apr 2021 20:59:09 +0000
Message-ID: <118813.c816192527@nixpkgs.nixlore.dev>
In-Reply-To: <118813@nixpkgs.nixlore.dev>
References: <118813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118813#issuecomment-816192527
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

username and password could run at the same time and clash on ports:

https://github.com/mbrubeck/agate/issues/50
Resolved by skipping for now

Are there any other concerns like if my host was using a port in the tests or does the sandbox account for that @SuperSandro2000 ?
e.g if my host uses 1984 for something
https://github.com/mbrubeck/agate/blob/master/tests/tests.rs#L264-L265
