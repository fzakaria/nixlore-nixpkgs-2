From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plausible: 1.4.4 -> 1.5.1
Date: Mon, 01 May 2023 06:45:44 +0000
Message-ID: <229201.r1407387393@nixpkgs.nixlore.dev>
In-Reply-To: <229201@nixpkgs.nixlore.dev>
References: <229201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229201#pullrequestreview-1407387393
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VM tests are failing.

ofborg/ci didn't trigger, because your commit message does not follow the format outlined in [CONTRIBUTING.md#submitting-changes](https://github.com/NixOS/nixpkgs/blob/ec5e9fa6893ad74c403c3810862b8876c1a76b02/CONTRIBUTING.md#submitting-changes).
Please `git commit --amend` your commit message to read `plausible: 1.4.4 -> 1.5.1`

~~// triggering VM tests manually for now:
@ofborg build plausible.passthru.tests~~

PS: In case you didn't know: You can run the tests on your machine via `nix-build -A plausible.passthru.tests` :)
