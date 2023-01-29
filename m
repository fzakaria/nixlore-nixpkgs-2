From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] [22.11] rustc: 1.64.0 -> 1.66.1
Date: Sun, 29 Jan 2023 08:37:17 +0000
Message-ID: <213287.c1407599431@nixpkgs.nixlore.dev>
In-Reply-To: <213287@nixpkgs.nixlore.dev>
References: <213287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213287#issuecomment-1407599431
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the CVE it applies when cloning with cargo via SSH. We do not do this for our Nix builds and hence for that use case it is not relevant. Upgrading rustc often causes regressions.

Of course where the CVE does matter is for users using cargo outside of our Nixpkgs builds and outside of Nix builds.

I do not think this is the correct solution, and instead think the correct solution is to simply inform users that 1.64.0 should not be used doing ... because ... instead of forcing an update which can cause regressions both in Nixpkgs and outside.
