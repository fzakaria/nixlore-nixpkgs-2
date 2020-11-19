From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python: Splice packages to better support cross
Date: Thu, 19 Nov 2020 17:05:20 +0000
Message-ID: <104201.c730510681@nixpkgs.nixlore.dev>
In-Reply-To: <104201@nixpkgs.nixlore.dev>
References: <104201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104201#issuecomment-730510681
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we're making changes that are (potentially) backwards-compatible, we should try to implement what we really want.

Well I think this change is pretty much backwards compatible? If we were to change things everywhere to be consistent (which I do want to do) that would be a bunch more reviewers and things. OK with doing that as a follow-up?

> nix-build -A pkgsCross.raspberryPi.python3.pkgs.numpy

Oh oops, I only did the fix for that with python 2. Sorry, fixed now.
