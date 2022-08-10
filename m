From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.galois: init at 0.0.32
Date: Wed, 10 Aug 2022 21:38:49 +0000
Message-ID: <185879.c1211304897@nixpkgs.nixlore.dev>
In-Reply-To: <185879@nixpkgs.nixlore.dev>
References: <185879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185879#issuecomment-1211304897
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How long do the tests run for you? I added pytest-xdist to checkInputs and it was just under 4 minutes on an older 32C/64T machine. If tests are run single-threaded I expect quite some test runtime.
