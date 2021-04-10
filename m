From: "layday" <layday@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 2x import slowdown in latest derivation of Python for macOS with nixpkgs-unstable
Date: Sat, 10 Apr 2021 14:35:46 +0000
Message-ID: <118810.c817146308@nixpkgs.nixlore.dev>
In-Reply-To: <118810@nixpkgs.nixlore.dev>
References: <118810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118810#issuecomment-817146308
X-GitHub-Login: layday
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You would not want to use `-O[O]` in development however, and for wrappers (like pip above), you'd have to export `PYTHONOPTIMIZE`.  I think optimisation levels are generally little used in Python.  Not sure what to suggest - I've gone in and ran `compileall` by hand but I'd not want to do that every time there's a new Python derivation nor is it something I'd recommend doing.
