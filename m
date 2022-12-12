From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wire-desktop blocks UI with login screen
Date: Mon, 12 Dec 2022 11:52:27 +0000
Message-ID: <205707.c1346341990@nixpkgs.nixlore.dev>
In-Reply-To: <205707@nixpkgs.nixlore.dev>
References: <205707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205707#issuecomment-1346341990
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli has experienced this same problem. This [outstanding version bump](https://github.com/NixOS/nixpkgs/pull/200189) didn't seem to resolve the problem either.

The macOS version has kept working over all the bumps. Maybe the wire-desktop deb has accrued a new dependency that we're not providing?
