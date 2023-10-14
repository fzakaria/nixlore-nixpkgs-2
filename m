From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldc: 1.30.0 -> 1.31.0, bump bootstrap ldc to 1.30.0, bump LLVM to 14
Date: Sat, 14 Oct 2023 12:07:14 +0000
Message-ID: <218905.c1762854602@nixpkgs.nixlore.dev>
In-Reply-To: <218905@nixpkgs.nixlore.dev>
References: <218905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218905#issuecomment-1762854602
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it would be nice to set `doCheck = true`, it fails some tests and the current setup -- having `checkPhase` without `doCheck` (which defaults to `false`) -- hides the problem
