From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: build with upstream llvm & PGO
Date: Tue, 27 Oct 2020 21:25:46 +0000
Message-ID: <101786.c717549593@nixpkgs.nixlore.dev>
In-Reply-To: <101786@nixpkgs.nixlore.dev>
References: <101786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101786#issuecomment-717549593
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weirdly enough every benchmark I've tried has worse results on pgo than on master, I don't think this should be merged until that's fixed.
Does anyone have an idea why that could be?

Speedometer master: 141.4
Speedometer pgo: 130.5

Kraken master: 696.9ms
Kraken pgo: 716.7ms

Octane master: 54105
Octane pgo: 52454
