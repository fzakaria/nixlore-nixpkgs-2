From: "hartwork" <hartwork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-big-picture: 1.0.0 -> 1.1.1
Date: Sun, 24 Jan 2021 14:50:29 +0000
Message-ID: <110201.c766360173@nixpkgs.nixlore.dev>
In-Reply-To: <110201@nixpkgs.nixlore.dev>
References: <110201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110201#issuecomment-766360173
X-GitHub-Login: hartwork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nothing wrong with updating packages or force pushing but you can check your builds locally with nix and enabled sandbox on almost any platform and you can also run a nixpkgs-review wip to check for regressions.

@SuperSandro2000 those would all be firsts to me so I'm afraid that's out of my time budget box right now.
The logs indicate that the PyPI files do not contain the test suite (which makes sense given their location). So we'll need to go back to fetching from GitHub with a bas32 checksum that you told me I cannot generate outside of nixOS and with mutliple iterations of ofborg more ahead. I think we're at a point now where I need someone to take over until I have more experience with nixOS myself. Should I close this PR?
