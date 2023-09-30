From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.robomachine: fix by using pyparsing_2
Date: Sat, 30 Sep 2023 07:12:00 +0000
Message-ID: <167678.r1651651238@nixpkgs.nixlore.dev>
In-Reply-To: <167678@nixpkgs.nixlore.dev>
References: <167678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167678#pullrequestreview-1651651238
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We cannot mix runtime versions in python-packages.nix as that can lead to collisions.
