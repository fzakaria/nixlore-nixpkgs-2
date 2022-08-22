From: "dduan" <dduan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift: 5.5.3 -> 5.6.2
Date: Mon, 22 Aug 2022 16:54:29 +0000
Message-ID: <186476.c1222634209@nixpkgs.nixlore.dev>
In-Reply-To: <186476@nixpkgs.nixlore.dev>
References: <186476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186476#issuecomment-1222634209
X-GitHub-Login: dduan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the failing test is `AutoDiff/compiler_crashers_fixed/sr14290-missing-debug-scopes-in-pullback-trampoline.swift`. Pretty random since this type of regression tests don't usually fail (they are there to guard against failures from source changes). Nevertheless we may want to disable it.
