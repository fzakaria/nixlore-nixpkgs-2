From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cheesecutter: unstable-2019-12-06 -> unstable-2020-04-03
Date: Wed, 23 Sep 2020 08:10:29 +0000
Message-ID: <97939.c697206787@nixpkgs.nixlore.dev>
In-Reply-To: <97939@nixpkgs.nixlore.dev>
References: <97939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97939#issuecomment-697206787
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm actually unsure if the current patching is enough, there are further dynamically loaded libraries in the `src/derelict/sdl` directory. I'll keep those & switching to the proper macOS Makefile on my todo list somewhere, but as long as it runs this is prolly enough to unbreak the package for ZHF for now.
