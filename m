From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: re-add USE_SYSTEM_FREETYPE functionality
Date: Sat, 12 Aug 2023 22:11:49 +0000
Message-ID: <248753.c1676121426@nixpkgs.nixlore.dev>
In-Reply-To: <248753@nixpkgs.nixlore.dev>
References: <248753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248753#issuecomment-1676121426
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did basic testing locally, built and ran the package, as well as ran the NixOS tests (`nix build .#nixosTests.musescore`). Cannot test for darwin or aarch64, but ofborg seem(ed) to be happy.

Edit: I also noticed that we aren't running MuseScore's cmake tests, could it be possible to get those running at some point?
