From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: fix libdbusmenu on kde
Date: Tue, 14 Feb 2023 08:25:55 +0000
Message-ID: <210593.c1429319188@nixpkgs.nixlore.dev>
In-Reply-To: <210593@nixpkgs.nixlore.dev>
References: <210593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210593#issuecomment-1429319188
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems in pkgs.tests there is nothing for vscode.

I believe the idea is that there should be no tests for vscode because we can't run unfree software on CI, but the tests for vscodium have to remain. I'll fix that separately.
