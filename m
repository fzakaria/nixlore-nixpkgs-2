From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 7.2.0 -> 8.0.0
Date: Tue, 21 Mar 2023 16:59:03 +0000
Message-ID: <221547.c1478258355@nixpkgs.nixlore.dev>
In-Reply-To: <221547@nixpkgs.nixlore.dev>
References: <221547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221547#issuecomment-1478258355
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @alyssais on the other hand, on aarch64-darwin we also had 1 test failure with 7.2.0, which now appears fixed on 8.0.0, so while the specific test changed, we're trading one SIGABRT for another, so the overall level of failure isn't actually increasing...

Yeah, but since we're still in early RC phase, there's a good chance we could get a report upstream and get to **zero** test failures on aarch64-darwin.
