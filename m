From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: 1.29.3 -> 1.29.4
Date: Tue, 17 Jan 2023 21:15:06 +0000
Message-ID: <211227.c1386060025@nixpkgs.nixlore.dev>
In-Reply-To: <211227@nixpkgs.nixlore.dev>
References: <211227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211227#issuecomment-1386060025
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not adding a simple test to `nixosTests` and calling them with
```
passthru.tests = nixosTests.deno;
```
:)
