From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nassl: improve overridden openssl versions
Date: Sun, 07 Nov 2021 00:47:24 +0000
Message-ID: <144939.c962531149@nixpkgs.nixlore.dev>
In-Reply-To: <144939@nixpkgs.nixlore.dev>
References: <144939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144939#issuecomment-962531149
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh of course that's the bug I'm trying to fix.

Could it have been the "trying to build the python 3.8 and 3.9 versions at the same time and colliding on ports" darwin problem?
