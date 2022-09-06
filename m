From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcp: init at 0.4.0
Date: Tue, 06 Sep 2022 14:52:32 +0000
Message-ID: <152869.c1238263596@nixpkgs.nixlore.dev>
In-Reply-To: <152869@nixpkgs.nixlore.dev>
References: <152869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152869#issuecomment-1238263596
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@onny I underclocked my laptop to 500mhz and ran `nix build`, and indeed the tests fail. If you're running the tests on too slow a machine, they will fail. The clue is in the name of the test `TestTimeCriticalProtocol`. It is "time critical", which means it will fail if the test does not complete fast enough. Not sure what to do to fix this, other than disable the checks entirely.
