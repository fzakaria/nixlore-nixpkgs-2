From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_sile:_0.10.12_=E2=86=92_0.10.13?=
Date: Mon, 30 Nov 2020 14:57:00 +0000
Message-ID: <105438.c735836131@nixpkgs.nixlore.dev>
In-Reply-To: <105438@nixpkgs.nixlore.dev>
References: <105438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105438#issuecomment-735836131
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I'm not exactly sure what that error is about, but here are a couple things to note:

1. The error being thrown suggests that automake tooling didn't run properly on `sile.in`, otherwise those lines would not be placeholders they would be valid Lua code.
2. This bit of the `Makefile.am` & `configure.ac` files hasn't changed at all since the last release, nor indeed many releases before that.
3. This isn't *just* a problem with SILE on macOS, the Homebrew builds for this release went off without a hitch and are already in the wild.

I don't know what to say is causing this, that's just some info that might help narrow it down.
