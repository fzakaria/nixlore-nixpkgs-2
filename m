From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heroic: init at 1.10.3
Date: Thu, 11 Aug 2022 14:13:15 +0000
Message-ID: <148470.c1212045590@nixpkgs.nixlore.dev>
In-Reply-To: <148470@nixpkgs.nixlore.dev>
References: <148470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148470#issuecomment-1212045590
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I installed Heroic, installed a game "Plague Tale: Innocence" to test it, on running the game with proton 7.0 the game failed to launch, I saw 2 errors in the logs, "***stack smashing detected***" and it also couldn't find python3.

I guess my question is not so much that, since I can run it elsewhere, but as a 1-month-in-or-so Nix noob, do you guys use any test suites to verify that things continue to work? (I'm guessing a test for something GUI-driven like Heroic might be difficult but not impossible, but I'm also wondering if the commandline `legendary` underneath is ever tested, or if anything in general ever is, or if "successful build with exit 0" is considered the only necessary "test"...)
