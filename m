From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnugrep: enable parallel build and tests
Date: Wed, 07 Jun 2023 21:39:31 +0000
Message-ID: <236229.c1581546262@nixpkgs.nixlore.dev>
In-Reply-To: <236229@nixpkgs.nixlore.dev>
References: <236229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236229#issuecomment-1581546262
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, that makes sense. I wonder if `gnugrep`'s failure something non-trivial (like initial environment size) or a sandbox configuration bug (if `darwin` implements sandbox) where we don't pass through enough into the build environment for emulator to just work.
