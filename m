From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agate: 3.0.1 -> 3.0.2
Date: Sun, 11 Apr 2021 21:12:58 +0000
Message-ID: <118813.c817373528@nixpkgs.nixlore.dev>
In-Reply-To: <118813@nixpkgs.nixlore.dev>
References: <118813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118813#issuecomment-817373528
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there any other concerns like if my host was using a port in the tests or does the sandbox account for that @SuperSandro2000 ?
e.g if my host uses 1984 for something

That shouldn't be an issue in sandbox because the network is also sandboxed but that fails on darwin.
