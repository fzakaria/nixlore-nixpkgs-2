From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-20.09] imagemagick7: 7.1.0-1 -> 7.1.0-2
Date: Sat, 26 Jun 2021 15:37:25 +0000
Message-ID: <128211.c869019667@nixpkgs.nixlore.dev>
In-Reply-To: <128211@nixpkgs.nixlore.dev>
References: <128211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128211#issuecomment-869019667
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the tests run on my machines I'd just like to point out that this release simply fixes a (debatably security-related from the looks of it) bug that was only _added_ in the 7.1.0-1 release, and we unnecessarily exposed our stable users to it by backporting the bump (which itself only fixed a TGA orientation bug).
