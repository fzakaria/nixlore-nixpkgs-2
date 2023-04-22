From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] haskellPackages: update stackage and hackage
Date: Sat, 22 Apr 2023 18:37:49 +0000
Message-ID: <227288.c1518724472@nixpkgs.nixlore.dev>
In-Reply-To: <227288@nixpkgs.nixlore.dev>
References: <227288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227288#issuecomment-1518724472
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> I fixed this one with a new release on Hackage, version 0.0.0.1. Problem was, that -0.00 was expected, but 0.00 was computed. So it was a slight rounding problem. Will Nix use the version from Hackage automatically or will it stick to the Stackage version?

By default, it will stick to the stackage version. I guess we have the choice between overriding that or disabling the tests for now.
