From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.reticulate: fallback to python3 from nixpkgs
Date: Wed, 09 Aug 2023 04:15:00 +0000
Message-ID: <244612.c1670625685@nixpkgs.nixlore.dev>
In-Reply-To: <244612@nixpkgs.nixlore.dev>
References: <244612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244612#issuecomment-1670625685
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it all comes down to what is "expected behaviour". I understand there are two scenarios

1. I run something with Nix, and I would expect that it will _not_ pick up pythons from any folder on my computer, but use a nix-wrapped python (optionally with some add-on packages)
2. You want to reproduce something that was done by a non-nix user (conda, venv, virtualenv, vanilla python, others?). In that case, you'd expect it to pick up a python from the system on which you run it.

Is this correct?  I know which one I'd expect, but most people may not agree.
