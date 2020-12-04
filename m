From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pyobjc: Reinit
Date: Fri, 04 Dec 2020 04:15:18 +0000
Message-ID: <102306.r544637797@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306#pullrequestreview-544637797
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Some of the changes here revert Big Sur support. If that's something you want to propose that should be a separate PR, but I'm assuming that's not intended. Looking at [PyObjC supported platforms][] it claims to run on macOS 10.9 or later, so the 10.12 support in nixpkgs should be sufficient. What kind of problems were you seeing when using the framework stubs? I see a few failures in check phases, but I can't tell if they're related to the framework stubs or not.

[PyObjC supported platforms]: https://pyobjc.readthedocs.io/en/latest/#supported-platforms
