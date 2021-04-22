From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3.pkgs.scancode-toolkit: init at 21.3.31
Date: Thu, 22 Apr 2021 01:03:09 +0000
Message-ID: <120009.c824461545@nixpkgs.nixlore.dev>
In-Reply-To: <120009@nixpkgs.nixlore.dev>
References: <120009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120009#issuecomment-824461545
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64 should be fixed by https://github.com/NixOS/nixpkgs/commit/bdbdfe928fc367d4272ebede1aaaf8e9e95bb8ec.

I also fixed python39.pkgs in whatever packages it was broken for (by disabling the tests that don't work on python 3.9).
