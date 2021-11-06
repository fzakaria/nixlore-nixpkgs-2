From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/setup: tell libtool about library paths
Date: Sat, 06 Nov 2021 01:08:46 +0000
Message-ID: <144749.c962299570@nixpkgs.nixlore.dev>
In-Reply-To: <144749@nixpkgs.nixlore.dev>
References: <144749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144749#issuecomment-962299570
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure what's up with OfBorg — lib/tests/release.nix builds fine for me…

I just rebuilt this on the machine that the lib-tests failed on, and they succeeded this time... Maybe vcunat's assessment is correct? https://github.com/NixOS/nixpkgs/pull/142602#issuecomment-961787154

If you see this again, don't be afraid to ping me (or post in the ofborg room on Matrix, or even ping me there too).

Anyways, let's have the bot try it again.

@ofborg eval

EDIT: Guh, it's still happening......... I don't know why. Maybe if you rebase, something will change...? Sorry >.<
