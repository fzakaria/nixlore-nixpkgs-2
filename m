From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Black 21.5b1 fails to build on Darwin
Date: Sat, 12 Jun 2021 03:29:59 +0000
Message-ID: <126639.c859990674@nixpkgs.nixlore.dev>
In-Reply-To: <126639@nixpkgs.nixlore.dev>
References: <126639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126639#issuecomment-859990674
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simply adding `export TMPDIR="/tmp"` makes the test pass and the build succeed.
