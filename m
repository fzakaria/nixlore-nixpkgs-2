From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyinstrument: 5.1.3 -> 5.1.4
Date: Sun, 13 Dec 2026 14:06:23 +0000
Message-ID: <594728.c7673744315@nixpkgs.nixlore.dev>
In-Reply-To: <594728@nixpkgs.nixlore.dev>
References: <594728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594728#issuecomment-7673744315
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a second commit updating glances 4.5.9 -> 5.0.0.1 (force-pushed, based on current master): glances 4.5.9's only rebuild failure in nixpkgs-review was its RESTful/browser test classes timing out on a fixed 5s server-startup sleep (connection refused on ports 61234/61235), unrelated to pyinstrument (glances does not import it at runtime). Glances 5.0 drops pyinstrument from dependencies entirely, and 5.0.0.1 builds cleanly locally (4256 passed, 488 skipped). This removes glances from the pyinstrument rebuild set.
