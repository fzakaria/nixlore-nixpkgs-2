From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.pytest-httpx: 0.15.0 -> 0.17.3
Date: Wed, 12 Jan 2022 22:31:24 +0000
Message-ID: <153406.c1011510252@nixpkgs.nixlore.dev>
In-Reply-To: <153406@nixpkgs.nixlore.dev>
References: <153406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153406#issuecomment-1011510252
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As home-assistant currently uses package overrides to have compatible httpx, httpcore and pytest-httpx packages, this change updates home-assistant dependencies (yet again) towards unsupported versions and applies patches that don't work in that environment. That would be fine if home-assistant weren't the only reverse dependency of most of these packages, but it is.

This clearly reveals that you in fact *did not* test home-assistant before going for a self-merge only *one minute* after marking this PR as ready for review.

Please take a step back from quick self-merges and give others some time to review your changes. https://discourse.nixos.org/t/merge-fast-and-break-things/16957
