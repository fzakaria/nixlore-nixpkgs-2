From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-c: 0.8.1 -> 0.9.2
Date: Wed, 25 Aug 2021 22:30:02 +0000
Message-ID: <133988.c905919260@nixpkgs.nixlore.dev>
In-Reply-To: <133988@nixpkgs.nixlore.dev>
References: <133988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133988#issuecomment-905919260
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a small comment that this broke the darwin build.
I thought it was impossible to test on darwin since there were too many rebuilds, but I should have at least tested that the main package builds.
There is another PR that attempts to fix the build here https://github.com/NixOS/nixpkgs/pull/135030
I'll remember to at least test that the main packages build next time.
